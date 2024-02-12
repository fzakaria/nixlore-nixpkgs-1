From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.pyannote-audio: init at 3.1.1 (+16 Dependencies)
Date: Mon, 12 Feb 2024 09:55:34 +0000
Message-ID: <287595.rc1485947687@nixpkgs.nixlore.dev>
In-Reply-To: <287595.patch.de98f2bad1ec@nixpkgs.nixlore.dev>
References: <287595@nixpkgs.nixlore.dev> <287595.patch.de98f2bad1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287595#discussion_r1485947687
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscaffoldext-django/default.nix b/pkgs/development/python-modules/pyscaffoldext-django/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyscaffoldext.django" ];
> +
> +  meta = with lib; {
> +    description = "Integration of django builtin scaffold cli (django-admin) into PyScaffold";
> +    homepage = "https://pypi.org/project/pyscaffoldext-django/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

More Empty maintainers. I won't mark them all.
