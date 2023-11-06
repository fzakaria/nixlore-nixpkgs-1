From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshx: init at unstable-2023-11-04
Date: Mon, 06 Nov 2023 09:36:44 +0000
Message-ID: <265822.rc1383011405@nixpkgs.nixlore.dev>
In-Reply-To: <265822@nixpkgs.nixlore.dev>
References: <265822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265822#discussion_r1383011405
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sshx/default.nix b/pkgs/tools/misc/sshx/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  env = {
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  meta = with lib; {
> +    description = "Fast, collaborative live terminal sharing over the web";
> +    homepage = "git@github.com:ekzhang/sshx.git";

Copy and paste error?

```suggestion
    homepage = "https://github.com/ekzhang/sshx";
```
