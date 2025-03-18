From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia_{110,111}{,-bin}: update
Date: Tue, 18 Mar 2025 14:16:02 +0000
Message-ID: <389052.c2733421889@nixpkgs.nixlore.dev>
In-Reply-To: <389052@nixpkgs.nixlore.dev>
References: <389052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389052#issuecomment-2733421889
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test results for `julia.withPackages`:

* `julia_110`: 0 failures in top 500 packages
* `julia_111`: 2 failures in the top 500 packages, both GPU-related

* `julia_110-bin`: 0 failures in top 500 packages
* `julia_111-bin`: 2 failures in the top 500 packages, both GPU-related
