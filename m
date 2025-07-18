From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.jdk
Date: Fri, 18 Jul 2025 02:22:50 +0000
Message-ID: <425328.c3086447772@nixpkgs.nixlore.dev>
In-Reply-To: <425328@nixpkgs.nixlore.dev>
References: <425328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425328#issuecomment-3086447772
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would anyone from @NixOS/java be able to help review the PRs and merge them? Thanks in advance!

We have four pending PRs trying to fix this: 

1. #425529 
2. #419026 (only fixes jetbrains.jdk21) + #425814 (fixes jetbrains.jdk17)
3. #426285



=== updates July 20 


I can confirm that #425529 is the only PR that `idea-community-bin` does not crash while opening a markdown file.
