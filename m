From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.18.1 -> 20.18.2
Date: Wed, 22 Jan 2025 11:08:08 +0000
Message-ID: <375595.c2606945961@nixpkgs.nixlore.dev>
In-Reply-To: <375595@nixpkgs.nixlore.dev>
References: <375595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375595#issuecomment-2606945961
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does this go against master but the backport is against staging?

Because 1e99bcac6f2b2bb2caee862c34976474280ea924 never landed on 24.11 (as it's a potential breaking change), so touching nodejs_20 on 24.11 causes mass rebuild
