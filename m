From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.faiss (on Darwin)
Date: Mon, 09 Sep 2024 19:49:50 +0000
Message-ID: <340842.c2338952296@nixpkgs.nixlore.dev>
In-Reply-To: <340842@nixpkgs.nixlore.dev>
References: <340842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340842#issuecomment-2338952296
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, cherry-picking the patch didn't work. I'll close this for now as I don't see a way to patch around it; I'll see if I can lobby for an interim faiss release.
