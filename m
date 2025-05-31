From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] readest: 0.9.43 -> 0.9.51; disable telemetry
Date: Sat, 31 May 2025 16:00:41 +0000
Message-ID: <411465.c2925369388@nixpkgs.nixlore.dev>
In-Reply-To: <411465@nixpkgs.nixlore.dev>
References: <411465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411465#issuecomment-2925369388
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT `optOutTelemetry()` only gets ran when toggling telemetry in the UI so [`TELEMETRY_OPT_OUT_KEY`](https://github.com/readest/readest/commit/68c3c45da37d3d31e05bfe37613235d6b86977cd#diff-57e7b1f54041418743762e4822ef9db6b345a860900ff8ea55df09b2d0b0b115R3) would also have to be set to `'true'`.

"Help improve Readest" is not ticked in the menu, so I assume it's off.
I get your point though. I thought it might also be set [here](https://github.com/readest/readest/commit/68c3c45da37d3d31e05bfe37613235d6b86977cd#diff-7db106f56eee20dee4e5117d66241f38ff0355b820268f6096e622f33fa04086R44). I don't know enough about it though, so I would love a second opinion on that.

Else we could just set `TELEMETRY_OPT_OUT_KEY` additionally, doesn't hurt to double opt-out, right?
