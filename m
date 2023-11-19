From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add zapzap application
Date: Sun, 19 Nov 2023 17:19:08 +0000
Message-ID: <268513.rc1398460962@nixpkgs.nixlore.dev>
In-Reply-To: <268513.r1738688466@nixpkgs.nixlore.dev>
References: <268513@nixpkgs.nixlore.dev> <268513.r1738688466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268513#discussion_r1398460962
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zapzap/default.nix b/pkgs/applications/networking/instant-messengers/zapzap/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, pyqt6
> +, pyqt6-webengine
> +, dbus-python
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "zapzap";
> +  version = "4.5.5.2";

```suggestion
  version = "4.5.5.2";
  format = "setuptools";
```
