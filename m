From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirreldisk: Fix displaying of results
Date: Wed, 14 May 2025 01:30:41 +0000
Message-ID: <392876.r2838478554@nixpkgs.nixlore.dev>
In-Reply-To: <392876@nixpkgs.nixlore.dev>
References: <392876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392876#pullrequestreview-2838478554
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Another option: if we don't want to patch the squirreldisk application itself, we could just have a small inner derivation that specifically builds the older version of `pdu`.

Though I'd prefer the patching.

Reviewed-by: TomaSajt <TomaSajt@users.noreply.github.com>
