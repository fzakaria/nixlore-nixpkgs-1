From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Mon, 07 Jul 2025 21:36:57 +0000
Message-ID: <422909.c3046587761@nixpkgs.nixlore.dev>
In-Reply-To: <422909@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#issuecomment-3046587761
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason for including the update to 0.12.5 here instead of on a separate PR?
As for the enterprise feature problem, we should definitely not enable the feature by default, and should instead apply a patch with this commit: https://github.com/stalwartlabs/stalwart/commit/861471fde4285b35c6ccc4720730e630ff84563c

Edit: there are already open PRs that would update those packages:
- stalwart-mail: https://github.com/NixOS/nixpkgs/pull/420056
- webadmin: https://github.com/NixOS/nixpkgs/pull/420360
