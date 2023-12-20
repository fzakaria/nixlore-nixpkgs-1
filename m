From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overskride: init at 0.5.6
Date: Wed, 20 Dec 2023 07:35:43 +0000
Message-ID: <269055.rc1432354883@nixpkgs.nixlore.dev>
In-Reply-To: <269055.rc1411167735@nixpkgs.nixlore.dev>
References: <269055@nixpkgs.nixlore.dev> <269055.rc1411167735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269055#discussion_r1432354883
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overskride/package.nix b/pkgs/by-name/ov/overskride/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description =
> +      "A Bluetooth and Obex client that is straight to the point, DE/WM agnostic, and beautiful";
> +    homepage = "https://github.com/${owner}/${pname}";
> +    changelog = "https://github.com/${owner}/${pname}/blob/v${version}/CHANGELOG.md";
> +    license = licenses.gpl3Only;
> +    mainProgram = pname;

> If someone overrides this with a different pname, this will actually break. Please correct this.

Thanks. All I needed was a good reason to know this is not just a nitpick 😃

Update: Come to think of it, this would not have been the case with the initial `let... in` approach, would it?
