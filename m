From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gscan2pdf : Build failed (perl5.38.2-gscan2pdf-2.13.3)
Date: Fri, 17 Oct 2025 05:50:39 +0000
Message-ID: <355168.c3413981083@nixpkgs.nixlore.dev>
In-Reply-To: <355168@nixpkgs.nixlore.dev>
References: <355168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355168#issuecomment-3413981083
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has anyone tried to bisect the failure to see whether it's due to CMake 4?

The first bad commit is 0733e9b50c63aa4813b12efa9f0c88ce2b0ee260 (733bea6ab6fde335b5c7dd10bddb15353b3ce112 is building fine).
