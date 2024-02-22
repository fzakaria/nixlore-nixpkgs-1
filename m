From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock: init
Date: Thu, 22 Feb 2024 05:42:33 +0000
Message-ID: <289231.c1958742948@nixpkgs.nixlore.dev>
In-Reply-To: <289231@nixpkgs.nixlore.dev>
References: <289231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289231#issuecomment-1958742948
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think fetchNpmDeps and fetchNpmLock should be combined into one function. The names are currently not distinctive enough, and I feel like it would cause a lot of confusion about which one you should use

I've renamed `fetchNpmLock` to `importNpmLock` which is more analogous to what Rust packaging looks like. Hopefully the distinction makes it more clear.
