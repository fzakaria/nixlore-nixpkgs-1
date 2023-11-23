From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset.fileFilter` should allow filtering by file subpath/components
Date: Thu, 23 Nov 2023 22:18:17 +0000
Message-ID: <269504.c1824964374@nixpkgs.nixlore.dev>
In-Reply-To: <269504@nixpkgs.nixlore.dev>
References: <269504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269504#issuecomment-1824964374
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative solution that is equally powerful is for the users to do some `readDir` and returning file sets from that.
Might not feel "integrated", but seems quite efficient, because it's constructive rather than O(nm) steps where `m` is the complexity of the predicate reaching its return value.
