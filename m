From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document upkeep process
Date: Mon, 25 Mar 2024 10:47:28 +0000
Message-ID: <298479.rc1537387943@nixpkgs.nixlore.dev>
In-Reply-To: <298479.rc1537263244@nixpkgs.nixlore.dev>
References: <298479@nixpkgs.nixlore.dev> <298479.rc1537263244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298479#discussion_r1537387943
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -71,3 +71,44 @@ In order to resolve this issue, we propose backporting not just new patch releas
> [...]
> +## K3s upkeep for nixpkgs maintainers
> +
> +* Whenever adding a new major/minor K3s version to nixpkgs:
> +  - update `k3s` alias to the latest version.
> +  - add a NixOS release note scheduling the removal of all K3s packages but the latest
> +  - include migration information from both Kubernetes and K3s projects
> +
> +* After every NixOS release, all K3s versions but the latest should be removed by K3s maintainers.

@yajo Thanks for your suggestion.

I have tried to integrate what you said. Let me know how it went.

Also, feel free to nitpick on anything here.
