From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manifold: init at 2.5.1-unstable-2024-08-18
Date: Sun, 18 Aug 2024 15:24:50 +0000
Message-ID: <335412.c2295300341@nixpkgs.nixlore.dev>
In-Reply-To: <335412@nixpkgs.nixlore.dev>
References: <335412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335412#issuecomment-2295300341
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found out that also `pkg-config` is needed while building for cmake to find `tbb`. Updated PR.
