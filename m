From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.17.0 -> 0.84.0
Date: Tue, 23 Jan 2024 15:37:45 +0000
Message-ID: <282699.c1906329827@nixpkgs.nixlore.dev>
In-Reply-To: <282699@nixpkgs.nixlore.dev>
References: <282699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282699#issuecomment-1906329827
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada the weird thing is that when developing materialize locally I don't have rocksdb in my system nor do I link it dynamically. So think something is causing `cargo` to not build `librockdb-sys` from source and instead to attempt to link it
