From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaucheBootstrap: unbreak on darwin platform
Date: Fri, 11 Oct 2024 20:21:48 +0000
Message-ID: <347967.c2408073457@nixpkgs.nixlore.dev>
In-Reply-To: <347967@nixpkgs.nixlore.dev>
References: <347967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347967#issuecomment-2408073457
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this will work as‐is after https://github.com/NixOS/nixpkgs/pull/346043 lands in `master`, and the explicit framework dependency (along with `darwin.apple_sdk_11_0.callPackage`) will be deprecated at that point. If you don’t need this urgently, it might be better to wait a few weeks for the `staging-next` cycle to run. Otherwise I’m fine to merge this as a stop‐gap and we can clean it up later.
