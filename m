From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Fri, 17 Jan 2025 20:36:15 +0000
Message-ID: <369346.rc1920710955@nixpkgs.nixlore.dev>
In-Reply-To: <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev> <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#discussion_r1920710955
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -1,40 +1,118 @@
> [...]
> +      desktopName = "Anytype";
> +      comment = description;
> +      categories = [
> +        "Utility"
> +        "Office"
> +        "Calendar"
> +        "ProjectManagement"
> +      ];

Note: It is a valid warning, but I think given the scope of Anytype, that it is acceptable in this case. 
```
Anytype.desktop> /nix/store/m29w56wv1bawarmqd6c1zigwpa7k8l7d-Anytype.desktop/share/applications/Anytype.desktop:
hint: value "Utility;Office;Calendar;ProjectManagement" for key "Categories" in group "Desktop Entry" contains more than one main category;
application might appear more than once in the application menu
```
