From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 18:30:58 +0000
Message-ID: <397658.c2851960855@nixpkgs.nixlore.dev>
In-Reply-To: <397658@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#issuecomment-2851960855
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fmi-reference-fmus` build on aarch64-darwin that it is an unsupported system.. I think the same `meta.platforms` of `fmpy` should be used there.
