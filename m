From: "purefns" <purefns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntlmlib: init at 0.72
Date: Mon, 11 Mar 2024 23:58:04 +0000
Message-ID: <294582.rc1520573587@nixpkgs.nixlore.dev>
In-Reply-To: <294582.rc1518880858@nixpkgs.nixlore.dev>
References: <294582@nixpkgs.nixlore.dev> <294582.rc1518880858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294582#discussion_r1520573587
X-GitHub-Login: purefns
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
> +    description = "A robust, fast and efficient ‘first-class’ Python Library for NTLM authentication, signing and encryption.";
> +    license = lib.licenses.asl20;
> +    homepage = "https://github.com/ianclegg/ntlmlib/";
> +    maintainers = [ ];

Good to go now
