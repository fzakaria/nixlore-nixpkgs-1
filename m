From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netscanner: init at 0.4.1
Date: Mon, 11 Mar 2024 09:20:03 +0000
Message-ID: <294899.rc1519375029@nixpkgs.nixlore.dev>
In-Reply-To: <294899.patch.f44a5c7f6ce9@nixpkgs.nixlore.dev>
References: <294899@nixpkgs.nixlore.dev> <294899.patch.f44a5c7f6ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294899#discussion_r1519375029
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netscanner/package.nix b/pkgs/by-name/ne/netscanner/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/netscanner \
> +      --prefix PATH : "${lib.makeBinPath [iw]}"
> +  '';
> +
> +  meta = {
> +    description = "Network scanner with features like WiFi scanning, packetdump and more";
> +    homepage = "https://github.com/Chleba/netscanner";

```suggestion
    homepage = "https://github.com/Chleba/netscanner";
    changelog = "https://github.com/Chleba/netscanner/releases/tag/v${version}";
```
