From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-pgpubsub: init at 1.3.1
Date: Fri, 04 Jul 2025 10:56:58 +0000
Message-ID: <422315.rc2185051857@nixpkgs.nixlore.dev>
In-Reply-To: <422315.patch.1af6b1abf4d8@nixpkgs.nixlore.dev>
References: <422315@nixpkgs.nixlore.dev> <422315.patch.1af6b1abf4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422315#discussion_r2185051857
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pgpubsub/default.nix b/pkgs/development/python-modules/django-pgpubsub/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Lightweight background tasks using Django Channels and PostgreSQL NOTIFY/LISTEN";
> +    homepage = "https://github.com/PaulGilmartin/django-pgpubsub";
> +    changelog = "https://github.com/PaulGilmartin/django-pgpubsub/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ raitobezarius ];
> +  };

```suggestion
  meta = {
    description = "Lightweight background tasks using Django Channels and PostgreSQL NOTIFY/LISTEN";
    homepage = "https://github.com/PaulGilmartin/django-pgpubsub";
    changelog = "https://github.com/PaulGilmartin/django-pgpubsub/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ raitobezarius ];
  };
```
Did @RaitoBezarius give consent to maintain this?
