From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Add additional check dependencies
Date: Fri, 31 May 2024 19:27:08 +0000
Message-ID: <315543.c2142862043@nixpkgs.nixlore.dev>
In-Reply-To: <315543@nixpkgs.nixlore.dev>
References: <315543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315543#issuecomment-2142862043
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like at a certain point, it's better to run tests in separate derivations since the point of those tests is testing many integrations (depenency bloat is *the point*), but we've already been slipping down this slope.
