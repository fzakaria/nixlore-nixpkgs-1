From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: don't create dangling symlink
Date: Sat, 08 Feb 2025 19:33:47 +0000
Message-ID: <380404.c2645914294@nixpkgs.nixlore.dev>
In-Reply-To: <380404@nixpkgs.nixlore.dev>
References: <380404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380404#issuecomment-2645914294
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changes here look good to me, but now I checked, and I don't understand how `giac` or `gap` are related to this PR.

I didn't check myself, but I think `sage` depends on `maxima`. Thus, we try to build `sage` in nixpkgs-review. But for `sage`, we also need `gap` and `giac` - but those fail to build. That's why I get build failures while running nixpkgs-review - but those will not even show in the list of packages that nixpkgs-review tried to explicitly build.
