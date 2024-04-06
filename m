From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Limit check-by-name checks to specific paths
Date: Sat, 06 Apr 2024 23:55:27 +0000
Message-ID: <302218.c2041235182@nixpkgs.nixlore.dev>
In-Reply-To: <302218@nixpkgs.nixlore.dev>
References: <302218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302218#issuecomment-2041235182
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also was looking into git spare-checkout (similar to what I did [here](https://github.com/NixOS/nixpkgs/pull/302209)), but found the vast majority of the repo is needed at least without some effort mocking things out.
