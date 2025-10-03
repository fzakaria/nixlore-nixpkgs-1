From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 03 Oct 2025 21:22:16 +0000
Message-ID: <421125.c3367248813@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3367248813
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be great if the Perl/CPAN changes could be split into a separate PR, due to:
> 
> * Concerns about the required `cpan_id` parameter in the CPAN pURL spec (as described in this issue, needs to be discussed on the CPAN side)
> * The large update of `perl-packages` can cause conflicts with pending and upcoming changes in `perl-updates` for 25.11. (@marcusramberg)

@stigtsp please remove your reject by either dismissing it or approve. we just need to clarify the CPAN aspect in the other PR: https://github.com/NixOS/nixpkgs/pull/448343
