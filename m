From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosdns: init at 5.3.1
Date: Thu, 27 Jun 2024 08:40:52 +0000
Message-ID: <322682.rc1656715314@nixpkgs.nixlore.dev>
In-Reply-To: <322682.patch.0cdbfe30b5eb@nixpkgs.nixlore.dev>
References: <322682@nixpkgs.nixlore.dev> <322682.patch.0cdbfe30b5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322682#discussion_r1656715314
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mosdns/package.nix b/pkgs/by-name/mo/mosdns/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    version = testers.testVersion {
> +      package = mosdns;
> +      command = "${lib.getExe mosdns} version";
> +    };
> +  };
> +
> +  meta = {
> +    description = "DNS forwarder";

```suggestion
    description = "Modular, pluggable DNS forwarder";
```
