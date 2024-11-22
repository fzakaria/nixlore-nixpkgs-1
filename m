From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.hostPlatform.avx2Support not correctly detected
Date: Fri, 22 Nov 2024 15:21:15 +0000
Message-ID: <357766.c2494002781@nixpkgs.nixlore.dev>
In-Reply-To: <357766@nixpkgs.nixlore.dev>
References: <357766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357766#issuecomment-2494002781
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the usual approach is to compile all variants and detect at runtime which features are supported.
