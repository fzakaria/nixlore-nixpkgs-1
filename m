From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaucheBootstrap: unbreak on darwin platform
Date: Fri, 11 Oct 2024 21:17:59 +0000
Message-ID: <347967.c2408131946@nixpkgs.nixlore.dev>
In-Reply-To: <347967@nixpkgs.nixlore.dev>
References: <347967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347967#issuecomment-2408131946
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, this will work as‐is after #346043 lands in `master`, and the explicit framework dependency (along with `darwin.apple_sdk_11_0.callPackage`) will be deprecated at that point. If you don’t need this urgently, it might be better to wait a few weeks for the `staging-next` cycle to run. Otherwise I’m fine to merge this as a stop‐gap and we can clean it up later.

I have patched it through an overlay locally, and as long as there is a fix already committed, and will be available in few weeks, I'm fine with waiting.

So, please do as you please.

Thanks!
