From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fake-gcs-server: init at 1.52.2
Date: Fri, 28 Feb 2025 07:29:25 +0000
Message-ID: <385745.rc1974935467@nixpkgs.nixlore.dev>
In-Reply-To: <385745.patch.de26325e054f@nixpkgs.nixlore.dev>
References: <385745@nixpkgs.nixlore.dev> <385745.patch.de26325e054f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385745#discussion_r1974935467
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fake-gcs-server/package.nix b/pkgs/by-name/fa/fake-gcs-server/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    description = "Google Cloud Storage emulator & testing library";
> +    homepage = "https://github.com/fsouza/fake-gcs-server";
> +    license = lib.licenses.bsd2;
> +    mainProgram = "fake-gcs-server";
> +    # TODO: Find maintainers.
> +    maintainers = with lib.maintainers; [ ];

@jpetrucciani You interested in being the maintainer? I see you have it in your own Nix package repo.

https://github.com/jpetrucciani/nix/blob/1596170814eb053860bf67e3fe7ffe0f03ad6b06/pkgs/cloud/fake-gcs-server.nix

I've upstreamed the patches already.

https://github.com/fsouza/fake-gcs-server/pull/1902
