From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 01:46:32 +0000
Message-ID: <301010.rc1554479981@nixpkgs.nixlore.dev>
In-Reply-To: <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554479981
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    mv $out/bin/Rnwood.Smtp4dev $out/bin/smtp4dev
> +  '';
> +
> +  meta = with lib; {
> +    description = "smtp4dev - the fake smtp email server for development and testing";

```suggestion
    description = "The fake smtp email server for development and testing";
```

A few nits here. See the guidelines here: https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-description

- Avoid repeating the package name for brevity
- Capitalize the first letter of the description
