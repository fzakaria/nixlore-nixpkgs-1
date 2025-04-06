From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Sun, 06 Apr 2025 10:43:19 +0000
Message-ID: <396451.rc2030111682@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2030111266@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2030111266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2030111682
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/zizmor.yml b/.github/workflows/zizmor.yml
> @@ -0,0 +1,33 @@
> +name: GitHub Actions Security Analysis with zizmor 🌈
> +
> +on:
> +  push:
> +    branches: ["master", "release-**", "staging-**"]
> +  pull_request:
> +    branches: ["master", "release-**", "staging-**"]

Because it's not really actionable if it fails in an unrelated pull request that doesn't touch the CI configuration and also saves us some compute resources.
