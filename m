From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.fzf.enable breaks some bash completions
Date: Wed, 10 Apr 2024 20:53:39 +0000
Message-ID: <303195.c2048418490@nixpkgs.nixlore.dev>
In-Reply-To: <303195@nixpkgs.nixlore.dev>
References: <303195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303195#issuecomment-2048418490
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, I started a PR super-seeded by https://github.com/NixOS/nixpkgs/pull/303201 fixing this issue. As what I found this issue was already there previously but as most people didn't had the full integration enabled it didn't triggered the issue.
