From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby-3.3.8 cross (x86_64-linux -> aarch64-linux)
Date: Sun, 17 Aug 2025 16:31:24 +0000
Message-ID: <405767.c3194492522@nixpkgs.nixlore.dev>
In-Reply-To: <405767@nixpkgs.nixlore.dev>
References: <405767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405767#issuecomment-3194492522
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not seem to actually support cross-compiling yjit: https://github.com/ruby/ruby/blob/master/configure.ac#L3892
