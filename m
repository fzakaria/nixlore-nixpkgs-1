From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wal-lang: init at rev 06498c3f5341ce687a37ad52647f300b72dff52a
Date: Wed, 08 Nov 2023 17:35:16 +0000
Message-ID: <266305.rc1386982509@nixpkgs.nixlore.dev>
In-Reply-To: <266305.patch.5018a73f9aec@nixpkgs.nixlore.dev>
References: <266305@nixpkgs.nixlore.dev> <266305.patch.5018a73f9aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266305#discussion_r1386982509
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wal-lang/default.nix b/pkgs/development/python-modules/wal-lang/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pylibfst
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ics-jku/wal";
> +    description = "WAL enables programmable waveform analysis.";

```suggestion
    description = "Programmable waveform analysis";
```
