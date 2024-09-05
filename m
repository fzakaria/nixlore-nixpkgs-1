From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: 0.8.31 -> 0.8.33
Date: Thu, 05 Sep 2024 23:52:09 +0000
Message-ID: <339663.r2284334793@nixpkgs.nixlore.dev>
In-Reply-To: <339663@nixpkgs.nixlore.dev>
References: <339663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339663#pullrequestreview-2284334793
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and working with a real USB3Vision camera on aarch64-darwin and x86_64-linux.

Tests do not pass on Darwin with the sandbox enabled due to an upstream test that uses networking but I will fix that soon.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
