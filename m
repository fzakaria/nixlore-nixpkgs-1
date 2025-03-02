From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fake-gcs-server: init at 1.52.2
Date: Sun, 02 Mar 2025 14:01:33 +0000
Message-ID: <385745.rc1976635131@nixpkgs.nixlore.dev>
In-Reply-To: <385745.rc1974935467@nixpkgs.nixlore.dev>
References: <385745@nixpkgs.nixlore.dev> <385745.rc1974935467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385745#discussion_r1976635131
X-GitHub-Login: jpetrucciani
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

sure, that sounds fine to me!
