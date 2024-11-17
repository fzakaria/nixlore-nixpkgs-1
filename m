From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshelter: init at 0.18
Date: Sun, 17 Nov 2024 16:22:46 +0000
Message-ID: <322934.rc1845514626@nixpkgs.nixlore.dev>
In-Reply-To: <322934.patch.1f9dc38ca833@nixpkgs.nixlore.dev>
References: <322934@nixpkgs.nixlore.dev> <322934.patch.1f9dc38ca833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322934#discussion_r1845514626
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jshelter/package.nix b/pkgs/by-name/js/jshelter/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    mkdir -p $out/share/jshelter
> +    cp jshelter_{chrome,firefox}.zip $out/share/jshelter/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "An anti-malware Web browser extension to mitigate potential threats from JavaScript, including fingerprinting, tracking, and data collection";

```suggestion
    description = "Anti-malware browser extension to mitigate potential threats from JavaScript, including fingerprinting, tracking, and data collection";
```
