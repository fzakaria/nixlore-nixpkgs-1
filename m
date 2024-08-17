From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald-gateway: remove assertion making system and user args truly optional
Date: Sat, 17 Aug 2024 03:32:18 +0000
Message-ID: <328645.c2294607018@nixpkgs.nixlore.dev>
In-Reply-To: <328645@nixpkgs.nixlore.dev>
References: <328645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328645#issuecomment-2294607018
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you explain the difference between having both `--system` and `--user` vs "all accessible entries are served"? Is it just that `--merge` with neither `--system` nor `--user` is the only way to get remote journals? If so, doesn't that mean the assertion should rather be that at least one of `--system`, `--user`, and/or `--merge` needs to be used? Rather than one of `--system` or `--user`, and rather than (as you have it here) not caring?
