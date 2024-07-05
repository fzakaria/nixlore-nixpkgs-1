From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix runHook spelling mistakes
Date: Fri, 05 Jul 2024 06:00:45 +0000
Message-ID: <324603.c2210233053@nixpkgs.nixlore.dev>
In-Reply-To: <324603@nixpkgs.nixlore.dev>
References: <324603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324603#issuecomment-2210233053
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why this? [`f4fb1f5dd286b25689ea7a87bd284cf6e87171d3..b2c8ae28de812c719e91bd074c398e7beb070e40` (compare)](https://github.com/NixOS/nixpkgs/compare/f4fb1f5dd286b25689ea7a87bd284cf6e87171d3..b2c8ae28de812c719e91bd074c398e7beb070e40)

Because this problem is wider than I expected. Many packages aren't just lacking one of runHook, but most are lacking both. I need to come up with a better way to do full treewide changes.
