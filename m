From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 9.10.0 -> 10.2.1
Date: Tue, 20 May 2025 16:33:41 +0000
Message-ID: <387744.c2895132984@nixpkgs.nixlore.dev>
In-Reply-To: <387744@nixpkgs.nixlore.dev>
References: <387744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387744#issuecomment-2895132984
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank tagging you since you merged the last rocksdb update.

@adevress 

what is the plan for the rocksdb 10.X update, are we waiting for some dependent crates to start using it ?
I was checking rust-rocksdb and they still don't have a stable release with 10.x
Am planning to come back here once a stable release of rust-rocksdb has been made and one of the packages in nixpkgs has an update that targets it (stalwart mail for example).
Please post if you disagree.
