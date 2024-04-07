From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynmeagps: init at 1.0.35
Date: Sun, 07 Apr 2024 12:49:59 +0000
Message-ID: <302260.rc1554962111@nixpkgs.nixlore.dev>
In-Reply-To: <302260.patch.c8eabd7a1538@nixpkgs.nixlore.dev>
References: <302260@nixpkgs.nixlore.dev> <302260.patch.c8eabd7a1538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302260#discussion_r1554962111
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynmeagps/default.nix b/pkgs/development/python-modules/pynmeagps/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "pynmeagps"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/Knio/pynmea2";
> +    description = "Python 3 parser aimed primarily at the subset of the NMEA 0183 v4 protcol relevant to GNSS/GPS receivers.";

```suggestion
    description = "Python 3 parser aimed primarily at the subset of the NMEA 0183 v4 protcol relevant to GNSS/GPS receivers";
```
