From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: programs.librewolf
Date: Fri, 13 Dec 2024 14:10:58 +0000
Message-ID: <364819.c2541547472@nixpkgs.nixlore.dev>
In-Reply-To: <364819@nixpkgs.nixlore.dev>
References: <364819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364819#issuecomment-2541547472
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have you tried using the firefox config and then adding `programs.firefox.package = pkgs.librewolf;`? I think that might just do what you want to achieve
> 
> Note: I haven't tried this myself but I think this should work

Librewolf does read Firefox's default policy file (`/etc/firefox/policies.json`), so this should work.
