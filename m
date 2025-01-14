From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss: fails to install provided programs, but no error msg on build/nix-shell -p
Date: Tue, 14 Jan 2025 16:24:05 +0000
Message-ID: <373725.c2590440457@nixpkgs.nixlore.dev>
In-Reply-To: <373725@nixpkgs.nixlore.dev>
References: <373725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373725#issuecomment-2590440457
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, ok, thanks! That makes sense. I saw in the .nix file that `nss_latest` and `nss` were the same thing, but I didn't notice the need for `.tools` when choosing the package.

`nss` is the ESR version, while `nss_latest` is the rapid version for Firefox Rapid.
