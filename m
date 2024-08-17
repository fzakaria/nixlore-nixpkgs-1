From: "behoof4mind" <behoof4mind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubectl-sniff:init at 1.6.2
Date: Sat, 17 Aug 2024 12:33:20 +0000
Message-ID: <331587.c2294847342@nixpkgs.nixlore.dev>
In-Reply-To: <331587@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587#issuecomment-2294847342
X-GitHub-Login: behoof4mind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador, thank you for your review.
Sorry for delay, but now seems like everything is updated properly.

This line `rm $out/LICENSE` is here https://github.com/NixOS/nixpkgs/pull/331587/files#diff-a74b8276623cfd33bf9cfe7fc5f1872bf8fd3f679b704b4ac052a5cf6b8231a0R25, because for me LICENSE file conflict with another one from `php81Packages.composer`
