From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 07 Apr 2025 06:13:05 +0000
Message-ID: <396451.rc2030516132@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2030111266@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2030111266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2030516132
X-GitHub-Login: winterqt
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

I'm not sure if that would work well with https://github.com/NixOS/nixpkgs/pull/396451#issuecomment-2781154695, given the docs imply that the scan needs to run for the PR to be merged if we enable it.
