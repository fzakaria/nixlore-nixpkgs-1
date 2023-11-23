From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset.fileFilter` should allow filtering by file subpath/components
Date: Thu, 23 Nov 2023 22:17:17 +0000
Message-ID: <269504.c1824963768@nixpkgs.nixlore.dev>
In-Reply-To: <269504@nixpkgs.nixlore.dev>
References: <269504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269504#issuecomment-1824963768
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think we need something else for `cleanSource` parity. I think it should be something like `lib.fileset.directoryFilter`, which allows recursion to stop early. I'll think about it a bit and open another issue. (btw @roberth do you want a ping for these issues?)
