From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Thu, 17 Apr 2025 17:06:24 +0000
Message-ID: <391574.c2813574483@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#issuecomment-2813574483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't use kmscon for a while because it broke SDDM and with this patch I found 2 issues immediately:
- performance is pretty poor
- different TTYs do not work correctly. eg when opening vim on 1 it also displays at 3 but also the login prompt at the same time
