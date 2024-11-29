From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin
Date: Fri, 29 Nov 2024 21:16:05 +0000
Message-ID: <359918.c2508670423@nixpkgs.nixlore.dev>
In-Reply-To: <359918@nixpkgs.nixlore.dev>
References: <359918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359918#issuecomment-2508670423
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am way less married to the actual code than the API. I think the "select the components you want in Nix and get an Android environment" idea is a good API and android-nixpkgs does something similar. Regardless I think it is mostly good for users to have an option that's fundamentally the same thing underneath instead of quirks specific to either approach.
