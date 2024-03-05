From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.email-validator: 2.1.0 -> 2.1.1
Date: Tue, 05 Mar 2024 11:22:20 +0000
Message-ID: <291925.c1978536575@nixpkgs.nixlore.dev>
In-Reply-To: <291925@nixpkgs.nixlore.dev>
References: <291925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291925#issuecomment-1978536575
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What’s the best way to deal with an upstream which reissues tarballs that have different hashes?

Commonly we use archive.org for hash-unstable urls. If the new tarballs include security fixes, then they could be added in follow-up PRs
