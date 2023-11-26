From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] perl: 5.38.0 -> 5.38.2, 5.36.1 -> 5.36.3, perl-cross: 1.5 -> 84db4c71
Date: Sun, 26 Nov 2023 08:23:37 +0000
Message-ID: <269996.c1826720786@nixpkgs.nixlore.dev>
In-Reply-To: <269996@nixpkgs.nixlore.dev>
References: <269996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269996#issuecomment-1826720786
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could alternatively add patches:
- CVE-2023-47038 https://github.com/Perl/perl5/commit/92a9eb3d0d52ec7655c1beb29999a5a5219be664 
- ~~CVE-2023-47039 https://github.com/Perl/perl5/commit/8b943e377b1541a72513bb824d45603ab9a7fc97~~ (win32, so prob not needed for nixpkgs)
