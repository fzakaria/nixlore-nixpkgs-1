From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: 7.1.32 -> 7.3.42
Date: Sun, 29 Dec 2024 16:30:07 +0000
Message-ID: <369145.c2564774573@nixpkgs.nixlore.dev>
In-Reply-To: <369145@nixpkgs.nixlore.dev>
References: <369145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369145#issuecomment-2564774573
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Foundationd tags latest as 7.3.43 and everything after as prerelease. Ive been using 7.3.43 at day job but there have been some problems with it (making a multi region deployment) that dont happen with 7.1
All in all im not against updating to 7.3, but their official documentation still defaults to 7.1
7.3 is not the latest stable i think.

Personally i would use 7.3.43 rather than 56. I dont feel too strongly about that though, happy to merge the PR as is. We should just be aware that there might still be rough spots with 7.3 that are not in 7.1
