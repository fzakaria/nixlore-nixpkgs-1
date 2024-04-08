From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asahi-*: init
Date: Mon, 08 Apr 2024 15:33:22 +0000
Message-ID: <302205.rc1556048695@nixpkgs.nixlore.dev>
In-Reply-To: <302205.patch.5838eddf77e2@nixpkgs.nixlore.dev>
References: <302205@nixpkgs.nixlore.dev> <302205.patch.5838eddf77e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302205#discussion_r1556048695
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asahi-btsync/package.nix b/pkgs/by-name/as/asahi-btsync/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoDepsName = pname;
> +
> +  meta = with lib; {
> +    description = "A tool to sync Bluetooth pairing keys with macos on ARM Macs";
> +    homepage = "https://crates.io/crates/asahi-btsync";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lukaslihotzki ];
> +    mainProgram = "asahi-btsync";

```suggestion
    mainProgram = "asahi-btsync";
    platforms = ["aarch64-linux" ];
```
