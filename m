From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overskride: init at 0.5.6
Date: Tue, 19 Dec 2023 22:48:31 +0000
Message-ID: <269055.rc1432010368@nixpkgs.nixlore.dev>
In-Reply-To: <269055.rc1411167735@nixpkgs.nixlore.dev>
References: <269055@nixpkgs.nixlore.dev> <269055.rc1411167735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269055#discussion_r1432010368
X-GitHub-Login: eclairevoyant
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

they absolutely are, otherwise what's the whole point of requiring this to be set manually
