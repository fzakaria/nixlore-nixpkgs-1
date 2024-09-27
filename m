From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscaled: missing runtime dependency `su`
Date: Fri, 27 Sep 2024 14:35:09 +0000
Message-ID: <344803.c2379429824@nixpkgs.nixlore.dev>
In-Reply-To: <344803@nixpkgs.nixlore.dev>
References: <344803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344803#issuecomment-2379429824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The su binaries with setuid bit lives in NixOS at ``/run/wrappers/bin/su``.

So we probably want to add that path to the PATh variable.
