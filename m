From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convco: 0.5.2 -> 0.6.0
Date: Mon, 09 Sep 2024 03:38:53 +0000
Message-ID: <340650.r2288760212@nixpkgs.nixlore.dev>
In-Reply-To: <340650@nixpkgs.nixlore.dev>
References: <340650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340650#pullrequestreview-2288760212
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This build fine on my `x86_64-linux` machine, and release notes don't seem to have anything that would *obviously* break other platforms. 

(that said, I'm effectively blind to darwin breakage, considering adding a trivial passthru test after so I'll get feedback from CI)

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
