From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sandbar
Date: Sun, 14 Apr 2024 11:56:58 +0000
Message-ID: <303806.c2054024265@nixpkgs.nixlore.dev>
In-Reply-To: <303806@nixpkgs.nixlore.dev>
References: <303806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303806#issuecomment-2054024265
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builders are sensitive to naming but will not warn you about misspellings. `nativeBuildInput` is missing the `s` at the end, same with `buildInput`.

Also, ensure to sort the dependencies as per https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies
