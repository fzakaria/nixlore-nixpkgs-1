From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sun, 29 Dec 2024 23:00:16 +0000
Message-ID: <354700.rc1899205414@nixpkgs.nixlore.dev>
In-Reply-To: <354700.patch.0a5dffa511b9@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev> <354700.patch.0a5dffa511b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#discussion_r1899205414
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlmsg/package.nix b/pkgs/by-name/dw/dwlmsg/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  meta = with lib; {
> +    description = "A CLI tool for IPC communications with DWL window manager";
> +    longDescription = "This tool allows for scripting of window manager features in DWL, It relies on the IPC patch for DWL";
> +    homepage = "https://codeberg.org/notchoc/dwlmsg";
> +    license = licenses.gpl3Plus;
> +    #maintainers = with maintainers; [ Person1873 ];

New packages must have a maintainer.
```suggestion
    maintainers = with maintainers; [ Person1873 ];
```
You need to add yourself to maintainer-list.nix
