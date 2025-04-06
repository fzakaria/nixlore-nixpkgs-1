From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] wafHook: run waf without explicit python interpreter
Date: Sun, 06 Apr 2025 21:31:47 +0000
Message-ID: <396641.c2781682823@nixpkgs.nixlore.dev>
In-Reply-To: <396641@nixpkgs.nixlore.dev>
References: <396641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396641#issuecomment-2781682823
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is an idea, but let's see how well this works first. I would rather patchShebangs in the downstream expressions as needed.

Why? What is gained from not doing so in the hook?
