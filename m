From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 20 Feb 2025 16:34:27 +0000
Message-ID: <329213.rc1963953208@nixpkgs.nixlore.dev>
In-Reply-To: <329213.rc1963917778@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.rc1963917778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1963953208
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/openfoam-com.section.md b/doc/packages/openfoam-com.section.md
> @@ -0,0 +1,26 @@
> +# OpenFOAM (com) {#sec-openfoam-com}
> +
> +Unfortunately, OpenFOAM binaries assume you execute them via `bash`, after sourcing `$OPENFOAM_DIR/etc/bashrc`.
> +To avoid this, binaries from the derivation are wrapped so that they are executed with these requirements.
> +

I thought it could be useful to document it for users already familiar with OpenFOAM.
