From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.mtcnn: init at 0.1.1; python3Packages.retinaface: init at 0.0.17; python3Packages.deepface: init at 0.0.92; python3Packages.tf-keras: fix dependencies
Date: Wed, 31 Jul 2024 07:15:43 +0000
Message-ID: <331179.rc1698018191@nixpkgs.nixlore.dev>
In-Reply-To: <331179.patch.7a22485731a0@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev> <331179.patch.7a22485731a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179#discussion_r1698018191
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepface/default.nix b/pkgs/development/python-modules/deepface/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  # requires internet connection
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "deepface" ];
> +
> +  meta = with lib; {
> +    description = "A Lightweight Face Recognition and Facial Attribute Analysis (Age, Gender, Emotion and Race) Library for Python";

```suggestion
    description = "Lightweight Face Recognition and Facial Attribute Analysis (Age, Gender, Emotion and Race) Library for Python";
```
