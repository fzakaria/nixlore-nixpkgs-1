From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pcloud
Date: Sat, 08 Feb 2025 11:46:39 +0000
Message-ID: <380176.c2645171946@nixpkgs.nixlore.dev>
In-Reply-To: <380176@nixpkgs.nixlore.dev>
References: <380176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380176#issuecomment-2645171946
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, @dominicmeyer https://github.com/NixOS/nixpkgs/pull/370750 is what seems to be the culprit - especially since we don't build e.g. pcloud locally (we download binaries from the company's website and just extract them), so LLVM can't be at fault, because it's not involved.
