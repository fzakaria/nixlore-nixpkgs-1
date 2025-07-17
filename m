From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Thu, 17 Jul 2025 09:14:18 +0000
Message-ID: <425384.r3028659013@nixpkgs.nixlore.dev>
In-Reply-To: <425384@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#pullrequestreview-3028659013
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we merge this?

Just noting here: we should probably run a nixpkgs-review before [merging](https://github.com/NixOS/nixpkgs/pull/422969) to staging-next which is intended for bug fixes, not breaking more things.

`open-webui` along with several other packages on **master** are broken ever since the staging-next merge.
