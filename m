From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Kernel updates for 2024-04-10
Date: Wed, 10 Apr 2024 15:39:03 +0000
Message-ID: <303136.c2047884392@nixpkgs.nixlore.dev>
In-Reply-To: <303136@nixpkgs.nixlore.dev>
References: <303136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303136#issuecomment-2047884392
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I think `NFSD_V2_ACL` and `NFSD_V3` need to be unset for 5.15. You already did that for 6.1, but it seems as if the changes were backported to 5.15.
