From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] readest: 0.9.43 -> 0.9.51; disable telemetry
Date: Tue, 27 May 2025 20:07:07 +0000
Message-ID: <411465.c2913883762@nixpkgs.nixlore.dev>
In-Reply-To: <411465@nixpkgs.nixlore.dev>
References: <411465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411465#issuecomment-2913883762
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way in which we can make use of the [new telemetry opt-out](https://github.com/readest/readest/commit/68c3c45da37d3d31e05bfe37613235d6b86977cd)? I think it would be great if we could package with opt-out by default -> turn it into opt-in.

I agree, and I think we'd only have to [patch this line](https://github.com/readest/readest/commit/68c3c45da37d3d31e05bfe37613235d6b86977cd#diff-1eddf341eaa6329a617ca3cba384ffacb59619a153c02a95bab0c19fd070b6c2R44) to `false`.
