From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] lemmy-server: 0.19.21 -> 0.19.22
Date: Fri, 11 Dec 2026 18:09:33 +0000
Message-ID: <600916.c7630120212@nixpkgs.nixlore.dev>
In-Reply-To: <600916@nixpkgs.nixlore.dev>
References: <600916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600916#issuecomment-7630120212
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux test failed because github action runner lacks kvm for this architecture and uses TCG. `Shell did not start in time` https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/48835767630/job/150162084142#step:6:5394
