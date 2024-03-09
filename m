From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.teal_code: fix build error
Date: Sat, 09 Mar 2024 09:11:21 +0000
Message-ID: <294133.r1926165676@nixpkgs.nixlore.dev>
In-Reply-To: <294133@nixpkgs.nixlore.dev>
References: <294133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294133#pullrequestreview-1926165676
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested examples from vignette (had to change function name from `qenv` to `new_qenv` for it to work, as there's been a new release on CRAN, but other then that, everything works well) https://insightsengineering.github.io/teal.code/latest-tag/articles/qenv.html

LGTM

Reviewed-by: b-rodrigues <b-rodrigues@users.noreply.github.com>
