From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic-unwrapped.src: update hash
Date: Sun, 26 Jan 2025 22:08:40 +0000
Message-ID: <377111.c2614610406@nixpkgs.nixlore.dev>
In-Reply-To: <377111@nixpkgs.nixlore.dev>
References: <377111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377111#issuecomment-2614610406
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the PR! How did you find out this issue?

Was porting to useFetchCargoVendor, then when I ran `nix-update --version=skip tectonic-unwrapped` I noticed the source hash changed too.
