From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] wafHook: run waf without explicit python interpreter
Date: Sun, 06 Apr 2025 20:39:58 +0000
Message-ID: <396641.c2781646232@nixpkgs.nixlore.dev>
In-Reply-To: <396641@nixpkgs.nixlore.dev>
References: <396641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396641#issuecomment-2781646232
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is an idea, but let's see how well this works first. I would rather patchShebangs in the downstream expressions as needed.
