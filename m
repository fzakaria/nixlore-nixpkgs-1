From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: skip tests that require network, enable __darwinAllowLocalNetworking
Date: Wed, 02 Apr 2025 10:35:15 +0000
Message-ID: <394921.r2735810733@nixpkgs.nixlore.dev>
In-Reply-To: <394921@nixpkgs.nixlore.dev>
References: <394921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394921#pullrequestreview-2735810733
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And we have another skip candidate: `TestIntraQueryCache_ClientError`
https://hydra.nixos.org/build/293831995/nixlog/1
