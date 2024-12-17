From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Tue, 17 Dec 2024 13:32:00 +0000
Message-ID: <321026.c2548471876@nixpkgs.nixlore.dev>
In-Reply-To: <321026@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#issuecomment-2548471876
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good test but I don't think I can use ofborg

@ofborg build graalvm-oracle graalvmPackages.graalvm-oracle_17 graalvm-ce graalvmPackages.graaljs cq
