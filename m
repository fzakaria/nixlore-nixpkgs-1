From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Mon, 27 Jan 2025 07:33:26 +0000
Message-ID: <374132.rc1930081905@nixpkgs.nixlore.dev>
In-Reply-To: <374132.rc1917316856@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.rc1917316856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1930081905
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.md b/nixos/modules/services/web-servers/vencloud.md

Then it should be extended. Again, in it's current form it's not very helpful; just keeping this around because *maybe* it'll be helpful one day doesn't make much sense

Deprecations should also not be hidden away in docs. These are instead usually spit out during evaluation time via assertions or option renaming
