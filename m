From: "Myriad-Dreamin" <Myriad-Dreamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinymist: init at 0.11.1
Date: Tue, 26 Mar 2024 23:57:36 +0000
Message-ID: <298972.rc1540259734@nixpkgs.nixlore.dev>
In-Reply-To: <298972.patch.6200b145063f@nixpkgs.nixlore.dev>
References: <298972@nixpkgs.nixlore.dev> <298972.patch.6200b145063f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298972#discussion_r1540259734
X-GitHub-Login: Myriad-Dreamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymist/package.nix b/pkgs/by-name/ti/tinymist/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    outputHashes = {
> +         "typst-0.11.0" = "sha256-UzZ0tbC6Dhn178GQDyLl70WTp3h5WdaBCsEKgLisZ2M=";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "https://github.com/Myriad-Dreamin/tinymist ";

trailing space here?
