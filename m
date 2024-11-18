From: "yelite" <yelite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opentelemetry-collector-contrib
Date: Mon, 18 Nov 2024 03:36:13 +0000
Message-ID: <356708.c2481877944@nixpkgs.nixlore.dev>
In-Reply-To: <356708@nixpkgs.nixlore.dev>
References: <356708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356708#issuecomment-2481877944
X-GitHub-Login: yelite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's caused by https://github.com/open-telemetry/opentelemetry-collector-contrib/pull/34844. Generated code is removed.
