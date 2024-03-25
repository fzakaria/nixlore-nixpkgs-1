From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Mon, 25 Mar 2024 09:46:14 +0000
Message-ID: <271342.rc1537314833@nixpkgs.nixlore.dev>
In-Reply-To: <271342.patch.cc0f05649269@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.patch.cc0f05649269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1537314833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +let
> +  smu_version = "0.1.5-unstable-2024-01-03";
> +
> +  ## Upstream has not been merging PRs.
> +  ## Nixpkgs maintainers are providing a
> +  ## repo with PRs merged until upstream is
> +  ## updated.
> +  smu_src = fetchFromGitHub {

```suggestion
  version = "0.1.5-unstable-2024-01-03";

  ## Upstream has not been merging PRs.
  ## Nixpkgs maintainers are providing a
  ## repo with PRs merged until upstream is
  ## updated.
  src = fetchFromGitHub {
```
