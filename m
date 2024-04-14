From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: nomad-device-nvidia at v1.0.0
Date: Sun, 14 Apr 2024 22:33:34 +0000
Message-ID: <304108.rc1564959292@nixpkgs.nixlore.dev>
In-Reply-To: <304108.patch.da935162809c@nixpkgs.nixlore.dev>
References: <304108@nixpkgs.nixlore.dev> <304108.patch.da935162809c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304108#discussion_r1564959292
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix b/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "nomad-device-nvidia";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = pname;

```suggestion
    repo = "nomad-device-nvidia";
```

`repo = pname` is discouraged.
