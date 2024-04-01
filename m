From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stem: init at 1.8.2
Date: Mon, 01 Apr 2024 04:10:52 +0000
Message-ID: <300570.rc1545944626@nixpkgs.nixlore.dev>
In-Reply-To: <300570@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570#discussion_r1545944626
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stem/package.nix b/pkgs/by-name/st/stem/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "stem";
> +  version = "1.8.2";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.torproject.org/tpo/network-health/stem/-/archive/master/stem-master.zip";
> +    sha256 = "sha256-qHvg/T8oU9vtyPWK/fXxIPJlg1FPCc76SzdOTw5iNcQ=";

```suggestion
    hash = "sha256-qHvg/T8oU9vtyPWK/fXxIPJlg1FPCc76SzdOTw5iNcQ=";
```
