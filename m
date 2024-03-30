From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Sat, 30 Mar 2024 16:17:33 +0000
Message-ID: <299986.c2028207056@nixpkgs.nixlore.dev>
In-Reply-To: <299986@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#issuecomment-2028207056
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doc comments can be useful, but i would also like to note a few things:
1. overuse of individual function doc comments can lead to lower quality documentation that never explains the operation of the library as a whole
2. markdown-formatted doc comments are harder for editors to perform syntax highlighting on than external markdown documentation

i think the best approach is to have doc comments be *supplemental* to the existing nix manual, instead of replacing it.

additionally, you seem to have turned a few file-header comments into doc comments, and it's not clear how or if these should be rendered into the manual (probably not, since they mostly explain implementation details)
