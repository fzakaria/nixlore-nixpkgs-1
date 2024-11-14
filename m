From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caper: init at 0.9
Date: Thu, 14 Nov 2024 17:36:05 +0000
Message-ID: <274558.rc1842641465@nixpkgs.nixlore.dev>
In-Reply-To: <274558.patch.640ef7805e2a@nixpkgs.nixlore.dev>
References: <274558@nixpkgs.nixlore.dev> <274558.patch.640ef7805e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274558#discussion_r1842641465
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caper/package.nix b/pkgs/by-name/ca/caper/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      * Converting pcap expressions into BPF programs.
> +      * Converting between pcap expressions and English.
> +
> +      More info can be found in the Caper paper (https://www.nik.network/caper/pcap_semantics.pdf).
> +    '';
> +    homepage = "https://gitlab.com/niksu/caper";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [willow_ch];

```suggestion
    maintainers = with lib.maintainers; [ willow_ch ];
```
(new formatter)
