From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix eval after #293564
Date: Fri, 08 Mar 2024 15:38:59 +0000
Message-ID: <294259.c1985914151@nixpkgs.nixlore.dev>
In-Reply-To: <294259@nixpkgs.nixlore.dev>
References: <294259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294259#issuecomment-1985914151
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for that breakage, I thought I had tested a eval without an extraEnv, but it seems that I had missed that. 🙁  change looks good to me, even tho it's already merged anyways
