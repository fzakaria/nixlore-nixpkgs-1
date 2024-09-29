From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Sun, 29 Sep 2024 14:28:26 +0000
Message-ID: <342961.c2381379175@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2381379175
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: Honestly though now I wonder why was ofberg able to successfully evaluate? Does it not consider failing builds as a reason to fail the ci check?

It only evaled which isn't building. It didn't build because it couldn't match any commits to any package names in nixpkgs or it's too big.
