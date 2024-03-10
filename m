From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloak-pt: init at 2.9.0
Date: Sun, 10 Mar 2024 15:42:50 +0000
Message-ID: <294662.rc1518883836@nixpkgs.nixlore.dev>
In-Reply-To: <294662.patch.59c11c6cabff@nixpkgs.nixlore.dev>
References: <294662@nixpkgs.nixlore.dev> <294662.patch.59c11c6cabff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294662#discussion_r1518883836
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloak-pt/package.nix b/pkgs/by-name/cl/cloak-pt/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-X main.version=master(6b08af0)"
> +  ];
> +  meta = with lib; {
> +    homepage = "https://github.com/cbeuw/Cloak/";
> +    description = "Cloak is a pluggable transport that enhances traditional proxy tools like OpenVPN to evade sophisticated censorship and data discrimination.";

```suggestion
    description = "Cloak is a pluggable transport that enhances traditional proxy tools like OpenVPN to evade sophisticated censorship and data discrimination";
```
