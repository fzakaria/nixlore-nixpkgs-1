From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.safetensors: 0.4.4 -> 0.4.5
Date: Sun, 08 Sep 2024 07:17:26 +0000
Message-ID: <340262.c2336577134@nixpkgs.nixlore.dev>
In-Reply-To: <340262@nixpkgs.nixlore.dev>
References: <340262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340262#issuecomment-2336577134
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we expecting that much darwin failures?

The many `x86_64-darwin` failures are caused by "broken" `aws-sdk-cpp` (see https://github.com/NixOS/nixpkgs/issues/340087).
The rest don't look like regressions.
