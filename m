From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex-oidc: 2.38.0 -> 2.39.0
Date: Sun, 24 Mar 2024 16:44:25 +0000
Message-ID: <298222.c2016865443@nixpkgs.nixlore.dev>
In-Reply-To: <298222@nixpkgs.nixlore.dev>
References: <298222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298222#issuecomment-2016865443
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, this test has apparently been failing since October 2022: https://hydra.nixos.org/build/193878086

This point release doesn't make it worse so we might as well merge the PR and fix the test separately.
