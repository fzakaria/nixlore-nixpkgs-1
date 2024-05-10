From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlfmt: 0.12.0 -> 0.12.1
Date: Fri, 10 May 2024 12:22:35 +0000
Message-ID: <309773.r2049965628@nixpkgs.nixlore.dev>
In-Reply-To: <309773@nixpkgs.nixlore.dev>
References: <309773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309773#pullrequestreview-2049965628
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 👍 

I surprised when nix installed yamlfmt always outputs byte array, I spent few hours to debug...

- I checked the result of `nix run github:KDanisme/nixpkgs/auto-update/yamlfmt#yamlfmt -- .` is fixed
- The printing version is still 0.12.0 as yamlfmt author wrote in the release note

Reviewed-by: kachick <kachick@users.noreply.github.com>
