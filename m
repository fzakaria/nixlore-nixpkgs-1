From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions: update the download url
Date: Sun, 02 Jun 2024 16:15:51 +0000
Message-ID: <316693.rc1623521924@nixpkgs.nixlore.dev>
In-Reply-To: <316693.patch.6cc9994a574b@nixpkgs.nixlore.dev>
References: <316693@nixpkgs.nixlore.dev> <316693.patch.6cc9994a574b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316693#discussion_r1623521924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -82,39 +83,43 @@ def generate_extension_versions(
>      """
>  
>      # Determine extension version per shell version
> -    extension_versions: Dict[ShellVersion, ExtensionVersion] = {}
> +    # type: { ShellVersion: { 'version': int, 'pk': int } }

You can use https://docs.python.org/3.8/library/typing.html#typing.TypedDict
