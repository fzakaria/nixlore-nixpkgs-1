From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ludtwig: 0.8.0 -> 0.8.2
Date: Sat, 17 Feb 2024 17:40:02 +0000
Message-ID: <285799.rc1493375936@nixpkgs.nixlore.dev>
In-Reply-To: <285799.patch.9f51aec09c6a@nixpkgs.nixlore.dev>
References: <285799@nixpkgs.nixlore.dev> <285799.patch.9f51aec09c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285799#discussion_r1493375936
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/ludtwig/package.nix b/pkgs/by-name/lu/ludtwig/package.nix
> @@ -2,23 +2,23 @@
> [...]
> +  cargoHash = "sha256-Utho/foZOPz5K3WrOZjAkxvw7+J0RtbW0xvw/Txu/xk=";
>  
>    meta = with lib; {
>      description = "Linter / Formatter for Twig template files which respects HTML and your time.";
>      homepage = "https://github.com/MalteJanz/ludtwig";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ shyim ];
> +    maintainers = with maintainers; [ shyim maltejanz ];

```suggestion
    maintainers = with maintainers; [ shyim maltejanz ];
    mainProgram = "ludtwig";
```
