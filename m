From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.hostPlatform.avx2Support not correctly detected
Date: Fri, 22 Nov 2024 15:20:43 +0000
Message-ID: <357766.c2494000876@nixpkgs.nixlore.dev>
In-Reply-To: <357766@nixpkgs.nixlore.dev>
References: <357766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357766#issuecomment-2494000876
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you, my misunderstanding. Do you know if there is a recommended approach to building WITH native extensions?

There is `impureUseNativeOptimizations`, which will add `-march=native` to compiler invocations. I don't think it modifies the hostPlatform though.
