From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Sat, 20 Apr 2024 19:26:14 +0000
Message-ID: <298209.rc1573378694@nixpkgs.nixlore.dev>
In-Reply-To: <298209.patch.ff56833e4b65@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev> <298209.patch.ff56833e4b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#discussion_r1573378694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-gateway-bridge/package.nix b/pkgs/by-name/ch/chirpstack-gateway-bridge/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "ChirpStack Gateway Bridge abstracts Packet Forwarder protocols into Protobuf or JSON over MQTT";
> +    homepage = "https://www.chirpstack.io/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ stv0g ];
> +    platforms = [ "aarch64-linux" "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];

```suggestion
```
that is the default, we should not repeat it
