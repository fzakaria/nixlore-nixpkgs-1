From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.dtrace: init at 411
Date: Tue, 25 Mar 2025 00:18:51 +0000
Message-ID: <392918.c2749711725@nixpkgs.nixlore.dev>
In-Reply-To: <392918@nixpkgs.nixlore.dev>
References: <392918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392918#issuecomment-2749711725
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will try to look at this in more detail soon, but I’m curious what the use case is? My understanding was that DTrace is just kinda broken in general on Apple Silicon.

The use case is to generate USDT probe headers to put into Lix, ghc, etc. I have not tested whether dtrace works *in general* with USDT probes on macOS, but I can confirm that *this* dtrace generates the same headers as the system one, which means that it fulfils my objective in packaging it.
