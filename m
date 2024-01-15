From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: improve documentation for trivial text writing functions
Date: Mon, 15 Jan 2024 15:31:33 +0000
Message-ID: <277534.rc1452516158@nixpkgs.nixlore.dev>
In-Reply-To: <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev> <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534#discussion_r1452516158
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -84,37 +174,261 @@ writeTextFile {
>    executable = true;
>    destination = "/bin/my-file";
>  }
> -# Writes contents of file to /nix/store/<store path>
> +```
> +:::
> +

Please make these into separate examples. Also, pull the prose out into the surrounding text.
