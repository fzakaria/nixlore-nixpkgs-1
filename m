From: "Hasnep" <Hasnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqruff: init at 0.17.0
Date: Fri, 27 Sep 2024 12:54:51 +0000
Message-ID: <342435.c2379217524@nixpkgs.nixlore.dev>
In-Reply-To: <342435@nixpkgs.nixlore.dev>
References: <342435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342435#issuecomment-2379217524
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's because originally I based this branch on the `staging` branch which has Rust 1.81 (https://github.com/NixOS/nixpkgs/pull/339854). The `master` branch still has Rust 1.80, so this PR can't be merged until that's updated.
