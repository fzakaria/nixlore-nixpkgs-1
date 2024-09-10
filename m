From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessive CPU/Memory utilization evaluating cross-compiled packages causing OOMs during evaluation
Date: Tue, 10 Sep 2024 22:54:05 +0000
Message-ID: <338231.c2342301413@nixpkgs.nixlore.dev>
In-Reply-To: <338231@nixpkgs.nixlore.dev>
References: <338231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338231#issuecomment-2342301413
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splicing is the cause, and probably the importing of multiple sets contributes too.
