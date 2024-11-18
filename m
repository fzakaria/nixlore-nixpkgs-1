From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: use new cargo fetcher
Date: Mon, 18 Nov 2024 23:01:18 +0000
Message-ID: <356862.c2484317737@nixpkgs.nixlore.dev>
In-Reply-To: <356862@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862#issuecomment-2484317737
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Tomahna We can run nixpkgs-review to check what package can't be built and remove them.

Probably pinged the wrong person.

Also, these would probably result in eval errors.
If you look at the nixpkgs-vet CI jobs you can see which packages fail.
