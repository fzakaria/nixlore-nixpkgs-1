From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-openssl: init at 1.2.0
Date: Mon, 01 Apr 2024 19:59:33 +0000
Message-ID: <299626.rc1546788673@nixpkgs.nixlore.dev>
In-Reply-To: <299626.patch.c29744a0fe39@nixpkgs.nixlore.dev>
References: <299626@nixpkgs.nixlore.dev> <299626.patch.c29744a0fe39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299626#discussion_r1546788673
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-openssl/package.nix b/pkgs/by-name/tp/tpm2-openssl/package.nix

Since RFC 166 was accepted, could you reformat this with `nixfmt-rfc-style`? It would make it easier for me to read and presages the formatting of the whole codebase.
