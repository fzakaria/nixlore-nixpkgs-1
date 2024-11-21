From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ente-auth: 4.0.2 -> 4.1.6
Date: Thu, 21 Nov 2024 10:49:58 +0000
Message-ID: <357503.c2490779758@nixpkgs.nixlore.dev>
In-Reply-To: <357503@nixpkgs.nixlore.dev>
References: <357503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357503#issuecomment-2490779758
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This update fixes a security issue and should thus be backported to NixOS 24.11.

I am not sure how urgent ente-io/ente#3545 is but maybe we should try to only backport the fix to 24.11 and decide later if we want to update to 4.1.x?
