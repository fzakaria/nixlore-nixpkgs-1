From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addNugetDeps.fetch-deps: remove `set -u`
Date: Thu, 19 Dec 2024 17:25:27 +0000
Message-ID: <366556.r2515689280@nixpkgs.nixlore.dev>
In-Reply-To: <366556@nixpkgs.nixlore.dev>
References: <366556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366556#pullrequestreview-2515689280
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

After the staging PR gets into master, we could add back `-u` and `-o pipefail` after `genericBuild`. But considering how small this script is we may just leave it like that.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
