From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s2
Date: Sun, 18 Feb 2024 10:55:56 +0000
Message-ID: <287792.r1887205752@nixpkgs.nixlore.dev>
In-Reply-To: <287792@nixpkgs.nixlore.dev>
References: <287792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287792#pullrequestreview-1887205752
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would definitely use `lib.optionals` instead here.
