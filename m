From: "LiviaMedeiros" <LiviaMedeiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Mon, 18 Nov 2024 18:13:22 +0000
Message-ID: <355919.c2483783173@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2483783173
X-GitHub-Login: LiviaMedeiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor Thanks!
It seems that there's nothing out of ordinary in priority handling on NixOS. The test fix wasn't working, because the comparison was other way around. 😅 I'll open a PR with proper followup fix ASAP.

The patch is https://github.com/nodejs/node/commit/7f40deae6fee1534512ce25b25f9b89ec7e96aee.patch?full_index=1, it can be be applied on top of https://github.com/nodejs/node/commit/a094a8166cd772f89e92b5deef168e5e599fa815 instead of https://github.com/nodejs/node/commit/f60cc5871b3950a078356dbd30cb16ba64890916.
