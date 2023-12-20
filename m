From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: build from source
Date: Wed, 20 Dec 2023 07:49:31 +0000
Message-ID: <266313.c1864014273@nixpkgs.nixlore.dev>
In-Reply-To: <266313@nixpkgs.nixlore.dev>
References: <266313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266313#issuecomment-1864014273
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found that ant makes all features requiring external libs into optional. So the the ant built in this PR doesn't have optional features since I didn't add external deps. Maybe I should package the optional features in another package.
