From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volantes-cursors: don't build on aarch64-darwin
Date: Tue, 27 Aug 2024 19:52:10 +0000
Message-ID: <337750.c2313386895@nixpkgs.nixlore.dev>
In-Reply-To: <337750@nixpkgs.nixlore.dev>
References: <337750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337750#issuecomment-2313386895
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it times out on hydra, but does it complete locally?

Reportedly, no. It builds in 6 minutes on Hydra for `x86_64-darwin`, too, so something is clearly broken here.
