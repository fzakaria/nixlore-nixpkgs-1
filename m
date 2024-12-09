From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Mon, 09 Dec 2024 00:06:43 +0000
Message-ID: <350097.c2526526155@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2526526155
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems unprecedented to me. What other distros don't include `%h/.ssh/authorized_keys` by default? AFAIK it's standard practice to have this. A single issue with a PAM module that has already been fixed does not seem like motivation enough to break a broadly established norm here. I would be very against this being merged unless I'm wrong that users can broadly expect `%h/.ssh/authorized_keys` to work by default across the vast majority of distros.
