From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioccheck: fix build
Date: Wed, 17 Jan 2024 21:05:37 +0000
Message-ID: <281457.rc1456484538@nixpkgs.nixlore.dev>
In-Reply-To: <281457.patch.ec6f854bbd8a@nixpkgs.nixlore.dev>
References: <281457@nixpkgs.nixlore.dev> <281457.patch.ec6f854bbd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281457#discussion_r1456484538
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ioccheck/default.nix b/pkgs/tools/security/ioccheck/default.nix

Line 16, could you please put hash instead of sha256? (same issue line 29)
