From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Fri, 15 Nov 2024 20:38:46 +0000
Message-ID: <355919.c2479882698@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2479882698
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test indeed failed with just https://github.com/nodejs/node/commit/a094a8166cd772f89e92b5deef168e5e599fa815 applied and needed https://github.com/nodejs/node/commit/f60cc5871b3950a078356dbd30cb16ba64890916 to work.
