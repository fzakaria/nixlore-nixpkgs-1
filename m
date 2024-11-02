From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-to-ntfy: init at 0-unstable-2024-10-04
Date: Sat, 02 Nov 2024 09:44:35 +0000
Message-ID: <346731.rc1826536197@nixpkgs.nixlore.dev>
In-Reply-To: <346731.patch.e8207a15c0b7@nixpkgs.nixlore.dev>
References: <346731@nixpkgs.nixlore.dev> <346731.patch.e8207a15c0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346731#discussion_r1826536197
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-to-ntfy/package.nix b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kittyandrew";
> +    repo = "grafana-to-ntfy";
> +    rev = "325337f4dc2fe44427262f063f2a594cc226f55f";
> +    sha256 = "sha256-zEm06aq44IcUXIrm9Upovmifu4INpLjE3dMXahHppwk=";
> +  };
> +
> +  cargoHash = "sha256-IdONQaAgUBeuz5GNnJ0fSFG6X686QJsT7AiGUrLztt0=";

```suggestion
  cargoHash = "sha256-HIIzvvEPo463doGqx4w4Vqjpts0/US3R+tUZ7oeXgOg=";
```
