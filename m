From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _64gram: init at 1.1.15
Date: Mon, 01 Apr 2024 16:39:03 +0000
Message-ID: <294909.rc1546572901@nixpkgs.nixlore.dev>
In-Reply-To: <294909.patch.7257398f828a@nixpkgs.nixlore.dev>
References: <294909@nixpkgs.nixlore.dev> <294909.patch.7257398f828a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294909#discussion_r1546572901
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An unofficial Telegram Desktop providing Windows 64bit build and extra features";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.all;
> +    homepage = "https://github.com/TDesktop-x64/tdesktop";
> +    changelog = "https://github.com/TDesktop-x64/tdesktop/releases/tag/v${version}";
> +    maintainers = with maintainers; [ clot27 ];

```suggestion
    maintainers = with maintainers; [ clot27 ];
    mainProgram = "telegram-desktop";
```

```
=> nix run github:clot27/nixpkgs/init-64gram#_64gram
error: unable to execute '/nix/store/6b464aqwsb2aji9jl7kxq3mdbd8rll50-64Gram-1.1.15/bin/64Gram': No such file or directory
```
