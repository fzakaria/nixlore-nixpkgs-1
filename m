From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libjaylink: 0.3.1 -> 0.4
Date: Wed, 05 Feb 2025 02:09:07 +0000
Message-ID: <379195.c2635542798@nixpkgs.nixlore.dev>
In-Reply-To: <379195@nixpkgs.nixlore.dev>
References: <379195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379195#issuecomment-2635542798
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the upstream changelog: https://gitlab.zapb.de/libjaylink/libjaylink/-/commit/e6bf01712912bffbda7643aa3aeaeb8ccc338053 meson is now supported for building. So we could consider switching the package to use that.

I've tried but I've got several errors. it seems to me that it's still work in progress.

> It looks like ofborg didn't test building any dependent packages for some reason. I locally tested openocd with this branch, and I also built flashrom and flashprog successfully.

I will do a rebase. Hopefully that triggers the builds.
