From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: 2.0.3 -> 2.1.1
Date: Sun, 18 Aug 2024 16:15:11 +0000
Message-ID: <334044.c2295314583@nixpkgs.nixlore.dev>
In-Reply-To: <334044@nixpkgs.nixlore.dev>
References: <334044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334044#issuecomment-2295314583
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous versions of xgboost that had built successfully with cudaSupport are now failing on the same cudadevrt error. @jbedo, @b-rodrigues - any ideas on how to get around this?
