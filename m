From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] readest: 0.9.43 -> 0.9.51; disable telemetry
Date: Sat, 31 May 2025 15:03:35 +0000
Message-ID: <411465.c2925309249@nixpkgs.nixlore.dev>
In-Reply-To: <411465@nixpkgs.nixlore.dev>
References: <411465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411465#issuecomment-2925309249
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT `optOutTelemetry()` only gets ran when toggling telemetry in the UI so [`TELEMETRY_OPT_OUT_KEY`](https://github.com/readest/readest/commit/68c3c45da37d3d31e05bfe37613235d6b86977cd#diff-57e7b1f54041418743762e4822ef9db6b345a860900ff8ea55df09b2d0b0b115R3) would also have to be set to `'true'`.
