From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.9.0+463 -> 2023.12.1+402
Date: Sun, 18 Feb 2024 01:04:55 +0000
Message-ID: <289393.r1887058463@nixpkgs.nixlore.dev>
In-Reply-To: <289393@nixpkgs.nixlore.dev>
References: <289393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289393#pullrequestreview-1887058463
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason we're using commit hashes here instead of tags?
This commit seems to correspond to tag `v1.2.0`.

Changing this to use a tag instead of a commit would make it easier to spot malicious activity on nixpkgs: see https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-626566603
