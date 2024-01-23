From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.17.0 -> 0.84.0
Date: Tue, 23 Jan 2024 15:02:12 +0000
Message-ID: <282699.c1906237866@nixpkgs.nixlore.dev>
In-Reply-To: <282699@nixpkgs.nixlore.dev>
References: <282699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282699#issuecomment-1906237866
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petrosagg I've added the missing cargo.lock file, and made the change, thank you for taking the time.
the rocksdb issue looks like it's more of a problem. The rust rocksdb crate is quite old and only takes care of older rockdb version. We have to wait for an update of that crate, to then make an update in nixpkgs of the rocksdb crate. 
the rust rocksdb crate supports rocksdb 8.1 and currently nixkpkgs has rocksdb 8.3.2.
so we have to wait until everyone can update to 8.10.
I'll leave this in draft for now.
thanks again!
