From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 15:58:17 +0000
Message-ID: <320189.rc1672575487@nixpkgs.nixlore.dev>
In-Reply-To: <320189.patch.57c14391237b@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.patch.57c14391237b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672575487
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reprint/default.nix b/pkgs/development/python-modules/reprint/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "DrxNwhrvyBAgXz/MIXg+qRu5YpKoUAZjSC6GSYm/9U0=";
> +  };
> +  format = "wheel";
> +
> +  meta = {
> +    description =
> +      "A Python 2/3 module for binding variables and refreshing multi-line output in terminal.";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.asl20;
```
Please respect the license.
https://github.com/Yinzo/reprint/blob/e73be3f94d8b10870015e3ce6b378d4efb64128f/setup.py#L12
