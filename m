From: "bluelinden" <bluelinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle is broken after glibc update (under steam-run)
Date: Tue, 09 Apr 2024 10:40:14 +0000
Message-ID: <301798.c2044686249@nixpkgs.nixlore.dev>
In-Reply-To: <301798@nixpkgs.nixlore.dev>
References: <301798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301798#issuecomment-2044686249
X-GitHub-Login: bluelinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this same issue (and error) with the Rust compiler. The solution turned out to be to remove Cargo.lock and rebuild. Rust-analyzer is still broken.
