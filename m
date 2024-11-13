From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.2 -> 8.3
Date: Wed, 13 Nov 2024 16:00:10 +0000
Message-ID: <354568.c2474033774@nixpkgs.nixlore.dev>
In-Reply-To: <354568@nixpkgs.nixlore.dev>
References: <354568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354568#issuecomment-2474033774
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still agree with your idea (even with more context ^^). Currently we are lucky that the php package set is not that big, but as it slowly grows it becomes untenable to check the minimum version for every package.

I'd put the burden onto the package maintainer indeed. The package here and there that breaks and doesn't have a maintainer fixing it is more acceptable than not updating PHP versions.
