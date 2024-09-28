From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrq: init at 0.3.5
Date: Sat, 28 Sep 2024 18:57:31 +0000
Message-ID: <345123.rc1779737662@nixpkgs.nixlore.dev>
In-Reply-To: <345123.patch.7d3dae09263c@nixpkgs.nixlore.dev>
References: <345123@nixpkgs.nixlore.dev> <345123.patch.7d3dae09263c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345123#discussion_r1779737662
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrq/package.nix b/pkgs/by-name/qr/qrq/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    substituteInPlace qrq.c --replace-fail '80,' '4000,'
> +  '';
> +
> +  meta = {
> +    description = "High Speed Morse trainer - mirror of https://git.fkurz.net/dj1yfk/qrq";
> +    homepage = "https://github.com/dj1yfk/qrq";
> +    changelog = "https://github.com/dj1yfk/qrq/blob/${src.rev}/ChangeLog";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Plus;
```
