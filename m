From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.term-image: init at 0.7.2
Date: Fri, 01 Nov 2024 10:10:48 +0000
Message-ID: <347924.rc1825662533@nixpkgs.nixlore.dev>
In-Reply-To: <347924.patch.9675082459ed@nixpkgs.nixlore.dev>
References: <347924@nixpkgs.nixlore.dev> <347924.patch.9675082459ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347924#discussion_r1825662533
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Display images in the terminal with python";
> +    homepage = "https://github.com/AnonymouX47/term-image";
> +    changelog = "https://github.com/AnonymouX47/term-image/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ liff ];
> +  };

```suggestion
  meta = {
    description = "Display images in the terminal with python";
    homepage = "https://github.com/AnonymouX47/term-image";
    changelog = "https://github.com/AnonymouX47/term-image/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ liff ];
  };
```
