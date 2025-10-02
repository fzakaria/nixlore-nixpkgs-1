From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 02 Oct 2025 15:36:11 +0000
Message-ID: <421125.r3295225345@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#pullrequestreview-3295225345
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be great if the Perl/CPAN changes could be split into a separate PR, due to:

- Concerns about the required `cpan_id` parameter in the CPAN pURL spec (as described in this issue, needs to be discussed on the CPAN side)
- The large update of `perl-packages` can cause conflicts with pending and upcoming changes in `perl-updates` for 25.11. (@marcusramberg)
