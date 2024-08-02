From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update fishnet to 2.9.3, use pre-compiled binaries
Date: Fri, 02 Aug 2024 16:13:40 +0000
Message-ID: <330860.c2265727761@nixpkgs.nixlore.dev>
In-Reply-To: <330860@nixpkgs.nixlore.dev>
References: <330860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330860#issuecomment-2265727761
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given what @SuperSandro2000 said, it seems we do not want to merge this. Neither as a replacement to fishnet nor as fishnet-bin. So I think we can close this.

If you really need this there are ways to have a local overlay. Or if you want to maintain this separately from nixpkgs for others to use you can look into flakes.
