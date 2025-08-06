From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: compiler-rt (x86_64-linux -> aarch64-android)
Date: Wed, 06 Aug 2025 12:44:52 +0000
Message-ID: <269077.c3160018241@nixpkgs.nixlore.dev>
In-Reply-To: <269077@nixpkgs.nixlore.dev>
References: <269077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269077#issuecomment-3160018241
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think compiler-rt doesn't build a CRT because it's already provided by Bionic. I'll have a patch similar to #321586 coming soon.
