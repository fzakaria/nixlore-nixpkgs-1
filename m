From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 16:04:17 +0000
Message-ID: <320189.rc1672588029@nixpkgs.nixlore.dev>
In-Reply-To: <320189.patch.132205e87903@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.patch.132205e87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672588029
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "QsEVq/4c44xCkovOhXOj8Zh6rp4Ipq+NGjbTW25Fd6E=";
> +  };
> +  format = "wheel";
> +
> +  meta = {
> +    description =
> +      "VerilogAE is a Verilog-A tool useful for compact model parameter extraction.";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.gpl3Only;
```
Please respect the license.
https://github.com/pascalkuthe/OpenVAF/blob/a9697ae7780518f021f9f64e819b3a57033bd39f/setup.py#L22
