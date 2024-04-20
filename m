From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: unpin llvmPackages_15.stdenv on darwin
Date: Sat, 20 Apr 2024 17:34:41 +0000
Message-ID: <305575.c2067737822@nixpkgs.nixlore.dev>
In-Reply-To: <305575@nixpkgs.nixlore.dev>
References: <305575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305575#issuecomment-2067737822
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 305575` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- rubyPackages.libv8
- rubyPackages_3_1.libv8
- rubyPackages_3_2.libv8
- rubyPackages_3_3.libv8

  21 packages built:

- gollum
- mailcatcher
- rubyPackages.coffee-script (rubyPackages_3_1.coffee-script)
- rubyPackages.execjs (rubyPackages_3_1.execjs)
- rubyPackages.github-pages (rubyPackages_3_1.github-pages)
- rubyPackages.jekyll-coffeescript (rubyPackages_3_1.jekyll-coffeescript)
- rubyPackages.jekyll-webmention_io (rubyPackages_3_1.jekyll-webmention_io)
- rubyPackages.uglifier (rubyPackages_3_1.uglifier)
- rubyPackages_3_2.coffee-script
- rubyPackages_3_2.execjs
- rubyPackages_3_2.github-pages
- rubyPackages_3_2.jekyll-coffeescript
- rubyPackages_3_2.jekyll-webmention_io
- rubyPackages_3_2.uglifier
- rubyPackages_3_3.coffee-script
- rubyPackages_3_3.execjs
- rubyPackages_3_3.github-pages
- rubyPackages_3_3.jekyll-coffeescript
- rubyPackages_3_3.jekyll-webmention_io
- rubyPackages_3_3.uglifier
- v8
