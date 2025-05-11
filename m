From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_5: remove
Date: Sun, 11 May 2025 15:16:45 +0000
Message-ID: <378226.c2869934498@nixpkgs.nixlore.dev>
In-Reply-To: <378226@nixpkgs.nixlore.dev>
References: <378226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378226#issuecomment-2869934498
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you think we can go through with this now ahead of the release branch-off?

Critical parts of the rocm 5 package set like rocmPackages_5.hipblas don't even build so removing it seems sensible to me; it's already broken and the v6 package set works.

For the question of whether it's okay before the branch-off, ccing @leona-ya and @RossComputerGuy to confirm that's ok.
