From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caper: init at 0.9
Date: Thu, 14 Nov 2024 17:35:53 +0000
Message-ID: <274558.rc1842641247@nixpkgs.nixlore.dev>
In-Reply-To: <274558.patch.640ef7805e2a@nixpkgs.nixlore.dev>
References: <274558@nixpkgs.nixlore.dev> <274558.patch.640ef7805e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274558#discussion_r1842641247
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caper/package.nix b/pkgs/by-name/ca/caper/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp caper.native $out/bin/caper
> +  '';
> +
> +  meta = {
> +    description = "A tool for understanding and processing pcap (packet capture) expressions";

```suggestion
    description = "Tool for understanding and processing pcap (packet capture) expressions";
```
