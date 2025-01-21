From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Tue, 21 Jan 2025 22:42:49 +0000
Message-ID: <375551.rc1924454490@nixpkgs.nixlore.dev>
In-Reply-To: <375551.patch.40e66f8aea9a@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.patch.40e66f8aea9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r1924454490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-network-generator-hcloud/package.nix b/pkgs/by-name/sy/systemd-network-generator-hcloud/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-yzaEc0N7bXuZxqs4/D0pP6VNtVoMe2LwPGBjw5hzbXo=";
> +  };
> +
> +  vendorHash = "sha256-l3uOzNt6e9gQvjXa/+rxfaLER2AOsWVXwgZgBqHzquU=";
> +
> +  meta = with lib; {
> +    description = "Generate network units from Hetzner Cloud server metadata ";

```suggestion
    description = "Generate network units from Hetzner Cloud server metadata";
```
