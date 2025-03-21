From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 2.0.3 -> 2.0.4
Date: Fri, 21 Mar 2025 18:47:05 +0000
Message-ID: <391293.r2706949744@nixpkgs.nixlore.dev>
In-Reply-To: <391293@nixpkgs.nixlore.dev>
References: <391293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391293#pullrequestreview-2706949744
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems the Kubernetes tests are only failing due to transitive dependencies, not anything here. All other tests are also passing so we should be good :)

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
