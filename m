From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntlmlib: init at 0.72
Date: Tue, 12 Mar 2024 20:30:32 +0000
Message-ID: <294582.rc1522074375@nixpkgs.nixlore.dev>
In-Reply-To: <294582.patch.ee76baf01c34@nixpkgs.nixlore.dev>
References: <294582@nixpkgs.nixlore.dev> <294582.patch.ee76baf01c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294582#discussion_r1522074375
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ntlmlib/default.nix b/pkgs/development/python-modules/ntlmlib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sed -i "21,24c from collections import OrderedDict" ntlmlib/messages.py
> +  '';
> +
> +  meta = {
> +    description = "A robust, fast and efficient ‘first-class’ Python Library for NTLM authentication, signing and encryption";
> +    license = lib.licenses.asl20;
> +    homepage = "https://github.com/ianclegg/ntlmlib/";
> +    maintainers = lib.maintainers.purefns;

```suggestion
    maintainers = [ lib.maintainers.purefns ];
```
