From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.whisper: cleanup
Date: Thu, 27 Mar 2025 01:27:28 +0000
Message-ID: <382964.c2756192196@nixpkgs.nixlore.dev>
In-Reply-To: <382964@nixpkgs.nixlore.dev>
References: <382964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382964#issuecomment-2756192196
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did what I could. `carbon.routers` now imports fine, but the test still fails.

On `master`, we cannot even reach this stage, so there is no regression.
