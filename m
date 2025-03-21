From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo7: 7.1.1 -> 7.2
Date: Fri, 21 Mar 2025 06:43:37 +0000
Message-ID: <368000.c2742486269@nixpkgs.nixlore.dev>
In-Reply-To: <368000@nixpkgs.nixlore.dev>
References: <368000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368000#issuecomment-2742486269
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review and approval, @oxij, very much appreciated. It's been lingering around as a draft, because the computing resources I have access to where exhausted while trying to nixpkgs-review the changes in this PR.

Which commands did you run to test that "`stdenv` builds fine"?
Would `nix build .#stdenv` be sufficient?
