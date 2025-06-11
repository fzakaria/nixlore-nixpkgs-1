From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cromite: 137.0.7151.56 -> 137.0.7151.72
Date: Wed, 11 Jun 2025 20:01:53 +0000
Message-ID: <415840.c2963999390@nixpkgs.nixlore.dev>
In-Reply-To: <415840@nixpkgs.nixlore.dev>
References: <415840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415840#issuecomment-2963999390
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am, this needs backporting to 25.05 as it doesn't exist on 24.11 release.

https://github.com/NixOS/nixpkgs/pull/413020 looks like the only maintainer wants to drop maintainership and remove the package. Honestly we can merge the removal PR (I didn't yet as I wanted to see how https://github.com/NixOS/nixpkgs/issues/415695 would play out).
