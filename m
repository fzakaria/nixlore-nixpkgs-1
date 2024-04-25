From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_node-exporter:_1.7.0_=E2=86=92_1.8.0?=
Date: Thu, 25 Apr 2024 13:00:06 +0000
Message-ID: <306540.rc1579431170@nixpkgs.nixlore.dev>
In-Reply-To: <306540.patch.9ff5a910a507@nixpkgs.nixlore.dev>
References: <306540@nixpkgs.nixlore.dev> <306540.patch.9ff5a910a507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306540#discussion_r1579431170
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/node-exporter.nix b/pkgs/servers/monitoring/prometheus/node-exporter.nix
> @@ -5,17 +5,17 @@
> [...]
>    rev = "v${version}";
>  
>    src = fetchFromGitHub {
>      inherit rev;
>      owner = "prometheus";
>      repo = "node_exporter";
> -    sha256 = "sha256-+KY/YXEqT/40QzODOk8lKAo0zMcNuiMvj6ippbJE9ho=";
> +    sha256 = "sha256-TC7F/LQnn6OIhvWLy75MQyVGS7DlgJLbbaAUZUZTvEo=";

```suggestion
    hash = "sha256-TC7F/LQnn6OIhvWLy75MQyVGS7DlgJLbbaAUZUZTvEo=";
```
