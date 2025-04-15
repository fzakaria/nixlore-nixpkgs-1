From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Tue, 15 Apr 2025 08:17:21 +0000
Message-ID: <398653.c2804219160@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#issuecomment-2804219160
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, looks like everything is fine with ofborg. But the tests do fail on my mac mini m2 machine, the check on Darwin platfrom might be hardware speicified.

Well, your latest build does not affect anything on darwin, so there are no darwin rebuilds.
