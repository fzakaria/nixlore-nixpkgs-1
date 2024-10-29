From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k5prog: init at unstable-2023-12-29
Date: Tue, 29 Oct 2024 12:31:33 +0000
Message-ID: <288751.rc1820706931@nixpkgs.nixlore.dev>
In-Reply-To: <288751.patch.1d1fffe54aa7@nixpkgs.nixlore.dev>
References: <288751@nixpkgs.nixlore.dev> <288751.patch.1d1fffe54aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288751#discussion_r1820706931
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k5/k5prog/package.nix b/pkgs/by-name/k5/k5prog/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  passthru.updateScript = unstableGitUpdater {
> +    url = "https://github.com/sq5bpf/k5prog.git";
> +  };
> +
> +  meta = with lib; {
> +    description = "Quansheng UV-K5 EEPROM and flash programmer";
> +    homepage = "https://github.com/sq5bpf/k5prog";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
