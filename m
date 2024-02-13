From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.google-auth: 2.21.0 -> 2.27.0
Date: Tue, 13 Feb 2024 20:06:53 +0000
Message-ID: <288101.c1942350516@nixpkgs.nixlore.dev>
In-Reply-To: <288101@nixpkgs.nixlore.dev>
References: <288101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288101#issuecomment-1942350516
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even it is optional, it should be added to `propagatedBuildInputs`, right? Haven't seen this convention before, but it makes sense, so one can override the optional build dependencies if you just want the lib?
