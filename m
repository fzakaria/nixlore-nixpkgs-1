From: "PrimaMateria" <PrimaMateria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mockoon: 6.1.0 -> 8.1.1
Date: Wed, 01 May 2024 14:49:35 +0000
Message-ID: <306091.c2088577047@nixpkgs.nixlore.dev>
In-Reply-To: <306091@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091#issuecomment-2088577047
X-GitHub-Login: PrimaMateria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just finished the update.sh when I read your last comment. I can remove it then, because even it didn't work as your example from denaro. The problem is that `appimageTools.wrapType2`, for to me unknow reason, removes the version attribute from the derivation, but adds it to the `pname`. I modified the update.sh to extract the old version from the `pname` and then instead of `update-source-version` I used `sed`. At the end it worked, but I am unsure if this is a valid way.
