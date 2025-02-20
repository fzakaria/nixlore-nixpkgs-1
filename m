From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 20 Feb 2025 17:37:26 +0000
Message-ID: <329213.rc1964070955@nixpkgs.nixlore.dev>
In-Reply-To: <329213.rc1963917778@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.rc1963917778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1964070955
X-GitHub-Login: fricklerhandwerk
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

Hm, how would that impact user interaction? I imagine they'd still just run the command, and actually have to do less (i.e. don't have to manually ensure some files are in place somewhere). Maybe it would would help to make explicit in the phrasing that if one is used to openFOAM on traditional Linux distributions, one has to (not) do XYZ?
