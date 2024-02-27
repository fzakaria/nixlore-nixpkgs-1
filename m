From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imsprog: init at 1.3.2; nixos/programs/imsprog: init
Date: Tue, 27 Feb 2024 15:57:33 +0000
Message-ID: <291442.rc1504507704@nixpkgs.nixlore.dev>
In-Reply-To: <291442.patch.34a207ec0005@nixpkgs.nixlore.dev>
References: <291442@nixpkgs.nixlore.dev> <291442.patch.34a207ec0005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291442#discussion_r1504507704
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    wrapProgram $out/bin/IMSProg_database_update \
> +      --prefix PATH : ${lib.makeBinPath [ gnome.zenity wget ]}
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/bigbigmdm/IMSProg";
> +    description = "Program to read, write EEPROM chips use the CH341A programmer device";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
