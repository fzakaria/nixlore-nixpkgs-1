From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dafny` is not reproducible
Date: Sun, 24 Nov 2024 22:01:54 +0000
Message-ID: <358804.c2496256481@nixpkgs.nixlore.dev>
In-Reply-To: <358804@nixpkgs.nixlore.dev>
References: <358804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358804#issuecomment-2496256481
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is interesting. Do you have the diffoscope output lying around ?

The comment you mention is about one feature of dafny, probably not the most useful one. It does not mean that dafny is broken, but that we lost some extra features.

I have no idea how dotnet works, but I would assume that most of the randomness comes from there. Except maybe some timestamps from the logs.

I do not have the bandwidth to address this, and I am pretty certain all the versions of the package are functionally equivalent. 

Not sure if anyone wants to work on this (it is probably an interesting one leading to fixes in the dotnet ecosystem as a whole), and whether the issue should be left open. I would rather mark it as WONTFIX or something like that.

WDYT ?
