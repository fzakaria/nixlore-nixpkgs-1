From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] readest: 0.9.43 -> 0.9.51; disable telemetry
Date: Wed, 28 May 2025 04:39:18 +0000
Message-ID: <411465.c2914888660@nixpkgs.nixlore.dev>
In-Reply-To: <411465@nixpkgs.nixlore.dev>
References: <411465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411465#issuecomment-2914888660
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree, and I think we'd only have to [patch this line](https://github.com/readest/readest/commit/68c3c45da37d3d31e05bfe37613235d6b86977cd#diff-1eddf341eaa6329a617ca3cba384ffacb59619a153c02a95bab0c19fd070b6c2R44) to `false`.

Thanks, will do that later. I just create a `.patch` file in the same directory and add it to `patches`, right?
