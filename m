From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxsuite-nlp: init at 0.7.1
Date: Thu, 12 Sep 2024 09:03:03 +0000
Message-ID: <340476.rc1756450567@nixpkgs.nixlore.dev>
In-Reply-To: <340476.rc1755941034@nixpkgs.nixlore.dev>
References: <340476@nixpkgs.nixlore.dev> <340476.rc1755941034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340476#discussion_r1756450567
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxsuite-nlp/package.nix b/pkgs/by-name/pr/proxsuite-nlp/package.nix

wow, I didn't knew we could use `pythonImportsCheck` in `stdenv.mkDerivation`, so I was doing dubious things like https://github.com/NixOS/nixpkgs/commit/d791bfec05086daae182b284fd61d0d0cd9a2185 …
But  yes, with `pythonImportsCheckHook` it works, thanks a lot !
