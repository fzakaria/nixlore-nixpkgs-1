From: "catbrained" <catbrained@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: shuttle
Date: Thu, 05 Dec 2024 19:46:00 +0000
Message-ID: <361954.c2521257419@nixpkgs.nixlore.dev>
In-Reply-To: <361954@nixpkgs.nixlore.dev>
References: <361954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361954#issuecomment-2521257419
X-GitHub-Login: catbrained
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated cargo-shuttle from 0.47.0 to 0.49.0 on my machine and I now have the `shuttle` command which uses the new shuttle.dev platform API.
The only thing I changed in the package was the `version` and the hashes. I skimmed the shuttle changelog, but I didn't find any mention of this change, so not sure when that happened.

Anyway, #361827 should close this.
