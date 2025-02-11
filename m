From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.zstd: 0.1.1 -> 2024-04-22
Date: Tue, 11 Feb 2025 12:10:00 +0000
Message-ID: <381037.r2608534706@nixpkgs.nixlore.dev>
In-Reply-To: <381037@nixpkgs.nixlore.dev>
References: <381037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381037#pullrequestreview-2608534706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we fetch any of the open PRs https://github.com/tokers/zstd-nginx-module/pulls ?

I think we should fetch https://github.com/tokers/zstd-nginx-module/pull/44 . I am undecided about https://github.com/tokers/zstd-nginx-module/pull/43 as it is bigger. I think we want https://github.com/tokers/zstd-nginx-module/pull/23 to fix home-assistant. https://github.com/tokers/zstd-nginx-module/pull/22 is just tests, I don't think we are even running them.

To apply the patches we need to unpack the source and do some hacks as seen in https://github.com/NixOS/nixpkgs/commit/99afffdc3a54612249e17a15f387d70b7f13f84f
