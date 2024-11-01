From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] razer-cli: init at 2.2.1
Date: Fri, 01 Nov 2024 22:15:49 +0000
Message-ID: <348822.rc1826340867@nixpkgs.nixlore.dev>
In-Reply-To: <348822.patch.5ab633dbe618@nixpkgs.nixlore.dev>
References: <348822@nixpkgs.nixlore.dev> <348822.patch.5ab633dbe618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348822#discussion_r1826340867
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/razer-cli/package.nix b/pkgs/by-name/ra/razer-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/LoLei/razer-cli";
> +    description = "Command line interface for controlling Razer devices on Linux";
> +    mainProgram = "razer-cli";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.kaylorben ];

```suggestion
  meta = {
    homepage = "https://github.com/LoLei/razer-cli";
    description = "Command line interface for controlling Razer devices on Linux";
    mainProgram = "razer-cli";
    license = lib.licenses.gpl3;
    maintainers = [ lib.maintainers.kaylorben ];
```
