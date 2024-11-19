From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Tue, 19 Nov 2024 13:18:02 +0000
Message-ID: <349714.rc1848344608@nixpkgs.nixlore.dev>
In-Reply-To: <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1848344608
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
> @@ -1,25 +1,57 @@
> [...]
> +
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
> +
>    build-system = with pythonPackages; [ setuptools ];
> -  dependencies = with pythonPackages; [ configparser pyqt6 psutil requests
> -     beautifulsoup4 keyring requests-kerberos lxml dbus-python python-dateutil pysocks ];
> +
> +  dependencies = with pythonPackages; [

```suggestion
  dependencies = with python3Packages; [
```
