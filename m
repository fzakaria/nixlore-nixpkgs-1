From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeufin: 0.13.0 -> 0.14.8
Date: Tue, 29 Apr 2025 10:15:34 +0000
Message-ID: <396776.c2838224384@nixpkgs.nixlore.dev>
In-Reply-To: <396776@nixpkgs.nixlore.dev>
References: <396776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396776#issuecomment-2838224384
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean setting `sandbox = false` when building this, right? Isn't there a way to disable the sandbox for darwin in the derivation itself or somehow work around this?

There is `__darwinAllowLocalNetworking = true;` but I don't think it helps. And yes I meant `--option sandbox false`.
