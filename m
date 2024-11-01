From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: work around glpk aarch64 issue instead of disabling test
Date: Fri, 01 Nov 2024 07:40:30 +0000
Message-ID: <351248.c2451444940@nixpkgs.nixlore.dev>
In-Reply-To: <351248@nixpkgs.nixlore.dev>
References: <351248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351248#issuecomment-2451444940
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, that's actually another intermittent failure on the same file, but for some reason it seems to happen much more often now. Will import the patch at https://github.com/sagemath/sage/pull/38628.

Edit: #352810.
