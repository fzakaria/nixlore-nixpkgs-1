From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Tue, 28 Jan 2025 23:33:57 +0000
Message-ID: <354733.rc1933004548@nixpkgs.nixlore.dev>
In-Reply-To: <354733.patch.a09d941ad719@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.patch.a09d941ad719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1933004548
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    export HOME=$TMPDIR
> +  '';
> +
> +  disabledTests = [
> +    "test_interpreter"
> +  ];
> +
> +  propagatedInputs = [

```suggestion
  dependencies = [
```
Should go before `disabledTests`.
