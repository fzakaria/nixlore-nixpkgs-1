From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-json-widget: init at 2.0.1
Date: Sun, 27 Oct 2024 10:37:33 +0000
Message-ID: <351419.rc1818057621@nixpkgs.nixlore.dev>
In-Reply-To: <351419.rc1817859687@nixpkgs.nixlore.dev>
References: <351419@nixpkgs.nixlore.dev> <351419.rc1817859687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351419#discussion_r1818057621
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-json-widget/default.nix b/pkgs/development/python-modules/django-json-widget/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    ${python.interpreter} runtests.py
> +
> +    runHook postCheck
> +  '';

Thank you that worked :+1:
