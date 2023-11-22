From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pw3270: init at 5.4
Date: Wed, 22 Nov 2023 14:17:57 +0000
Message-ID: <268994.rc1402135721@nixpkgs.nixlore.dev>
In-Reply-To: <268994.patch.7f1ea97cf4e1@nixpkgs.nixlore.dev>
References: <268994@nixpkgs.nixlore.dev> <268994.patch.7f1ea97cf4e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268994#discussion_r1402135721
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pw3270/package.nix b/pkgs/by-name/pw/pw3270/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  enableParallelBuilds = true;
> +
> +  meta = with lib; {
> +    description = "3270 Emulator for gtk";
> +    homepage = "https://softwarepublico.gov.br/social/pw3270/";
> +    license = licenses.lgpl3;
> +    maintainers = [ maintainers.vifino ];

`meta.mainProgram` should be set
