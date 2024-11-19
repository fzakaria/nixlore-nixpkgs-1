From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Tue, 19 Nov 2024 17:51:19 +0000
Message-ID: <333546.c2486376644@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2486376644
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Playing around with this a bit and `<unknown>:0: error: underlying Objective-C module 'Kit' not found` seems suspicious. Do you know if running the equivalent commands to this derivation with an Xcode toolchain works? Especially an Xcode with Swift 5.8?
