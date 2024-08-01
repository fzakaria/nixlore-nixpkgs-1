From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.opentelemetry-api: 1.25.0 -> 1.26.0; opentelemetry-instrumentation: 0.46b0 -> 0.47b0
Date: Thu, 01 Aug 2024 00:59:44 +0000
Message-ID: <330418.c2261739544@nixpkgs.nixlore.dev>
In-Reply-To: <330418@nixpkgs.nixlore.dev>
References: <330418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330418#issuecomment-2261739544
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The number of rebuilds has increased due to the home-assistant test and aiobotocore type stubs, but both are light and I will merge them into master.
However, I have yet to see the reason of the failures due to this update.
You can see the logs from my nixpkgs-review results, so please check when you have time.
