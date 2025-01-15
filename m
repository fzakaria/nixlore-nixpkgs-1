From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Wed, 15 Jan 2025 20:49:25 +0000
Message-ID: <374132.rc1917316856@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917316856
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.md b/nixos/modules/services/web-servers/vencloud.md

Aside from the suggestions here, I'm not sure if this should be included in general. Documentation is nice, but this doesn't really do more than link to the upstream docs -- which is already done in the option descriptions

Ideally this would look more like [Garage's](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/garage.md) docs for example; otherwise I think it'd be fine to omit
