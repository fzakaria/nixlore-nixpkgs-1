From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mesa-nvk
Date: Fri, 12 Jan 2024 00:18:29 +0000
Message-ID: <280326.c1888185802@nixpkgs.nixlore.dev>
In-Reply-To: <280326@nixpkgs.nixlore.dev>
References: <280326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1888185802
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVK on 23.3 isn't very usable for games since it reports vulkan 1.0 conformance, but vkcube works.

mesa 24 bumps it to 1.1 and adds an override env var to allow pretending to have 1.3 support.

Mesa 24 requires build changes to handle some rust crates meson is trying to download during the build that I am not sure how to handle.
