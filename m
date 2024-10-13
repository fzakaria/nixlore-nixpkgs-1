From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] namida: init at 0.5.0
Date: Sun, 13 Oct 2024 12:09:11 +0000
Message-ID: <346285.rc1798290633@nixpkgs.nixlore.dev>
In-Reply-To: <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
References: <346285@nixpkgs.nixlore.dev> <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346285#discussion_r1798290633
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namida/package.nix b/pkgs/by-name/na/namida/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +      In the process some parts of Tsunami were also removed. In particular, after 2006 Tsunami was primarily maintained by Finnish VLBI scientists
> +      (primarily Jan Wagner at Metsähovi Radio Observatory), who added support for VLBI-specific real-time networking hardware. The project does not
> +      have access to any of this hardware, so porting is unfeasible. Presumably, the VLBI people are either still happily using Tsunami or have their
> +      own updated tools anyway.
> +    '';
> +    homepage = "https://github.com/meew0/namida";
> +    changelog = "https://github.com/meew0/namida/commits/namida/";

Commit history is not a changelog.
```suggestion
```
