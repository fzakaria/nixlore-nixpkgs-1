From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlivePackages: fix symlimk creation condition
Date: Mon, 03 Jun 2024 19:50:05 +0000
Message-ID: <316763.r2094717759@nixpkgs.nixlore.dev>
In-Reply-To: <316763@nixpkgs.nixlore.dev>
References: <316763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316763#pullrequestreview-2094717759
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good of course, sorry about the typo. I don't think there is a good test for this, rather, the `else` branch should be defensive and error out (except for when it really is correct, like for the scheme-* packages). I'll think about it and make another PR – for now let's fix staging.

Reviewed-by: xworld21 <xworld21@users.noreply.github.com>
