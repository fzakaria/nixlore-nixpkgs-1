From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: stalwart-cli
Date: Tue, 14 Jan 2025 15:44:58 +0000
Message-ID: <373687.c2590294987@nixpkgs.nixlore.dev>
In-Reply-To: <373687@nixpkgs.nixlore.dev>
References: <373687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373687#issuecomment-2590294987
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `stalwart-mail` already provides `stalwart-cli`. i guess the best approach would be to make a derivation of stalwart-mail which only builds stalwart-cli instead of adding a complete new package?
