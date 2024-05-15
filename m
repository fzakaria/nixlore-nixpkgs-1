From: "bastimeyer" <bastimeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 6.7.3 -> 6.7.4
Date: Wed, 15 May 2024 01:27:17 +0000
Message-ID: <311177.c2111416697@nixpkgs.nixlore.dev>
In-Reply-To: <311177@nixpkgs.nixlore.dev>
References: <311177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311177#issuecomment-2111416697
X-GitHub-Login: bastimeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Python 3.11 (which this package is based on), you don't need `exceptiongroup` as a dependency anymore since 6.7.4. See the changelog:
https://streamlink.github.io/changelog.html#streamlink-6-7-4-2024-05-12
