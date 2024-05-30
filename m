From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.5
Date: Thu, 30 May 2024 14:17:11 +0000
Message-ID: <315903.rc1620816014@nixpkgs.nixlore.dev>
In-Reply-To: <315903.patch.ad1b97b76a29@nixpkgs.nixlore.dev>
References: <315903@nixpkgs.nixlore.dev> <315903.patch.ad1b97b76a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315903#discussion_r1620816014
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    description =
> +      "Beautiful program to read your RSS/Atom feeds right in the terminal!";
> +    homepage = "https://github.com/TypicalAM/goread";
> +    changelog = "https://github.com/TypicalAM/goread/releases/tag/v${version}";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ meir ];
> +    mainProgram = "goread";
> +  };

```suggestion
  meta = {
    description = "Beautiful program to read your RSS/Atom feeds right in the terminal";
    homepage = "https://github.com/TypicalAM/goread";
    changelog = "https://github.com/TypicalAM/goread/releases/tag/v${version}";
    license = lib.licenses.gpl3Plus;
    mainProgram = "goread";
    maintainers = with lib.maintainers; [ meir ];
  };
```
