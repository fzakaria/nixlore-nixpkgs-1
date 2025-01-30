From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 30 Jan 2025 07:25:57 +0000
Message-ID: <354733.rc1935130108@nixpkgs.nixlore.dev>
In-Reply-To: <354733.patch.9c6b94bb313b@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.patch.9c6b94bb313b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1935130108
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    xonsh
> +  ];
> +
> +  meta = {
> +    description = "Bash-like interactive mode extensions for the xonsh shell. ";

```suggestion
    description = "Bash-like interactive mode extensions for the xonsh shell";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
