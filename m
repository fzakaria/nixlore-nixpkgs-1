From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Rainbowcrack: init at 1.8
Date: Thu, 19 Oct 2023 20:43:45 +0000
Message-ID: <261760.rc1366091138@nixpkgs.nixlore.dev>
In-Reply-To: <261760.r1688607399@nixpkgs.nixlore.dev>
References: <261760@nixpkgs.nixlore.dev> <261760.r1688607399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261760#discussion_r1366091138
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rainbowcrack/default.nix b/pkgs/tools/security/rainbowcrack/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r * $out/bin
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "Rainbowcrack packaging for Kali Linux";

This doesn't really describe what the package is very well. How about this?

```suggestion
    description = "Rainbow table generator to be used for password cracking";
```
