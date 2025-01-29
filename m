From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Wed, 29 Jan 2025 11:29:28 +0000
Message-ID: <373287.r2580746425@nixpkgs.nixlore.dev>
In-Reply-To: <373287@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#pullrequestreview-2580746425
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should promote  `pathWith` to follow the established patterns of the other types.
So we avoid cluttering the types api with more names. It would be very nice you are willing to give it a try to create the abstraction over the existing path types. :heart:
