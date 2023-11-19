From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlada: 23.0.0 -> 24.0.0
Date: Sun, 19 Nov 2023 13:43:13 +0000
Message-ID: <268270.c1817859882@nixpkgs.nixlore.dev>
In-Reply-To: <268270@nixpkgs.nixlore.dev>
References: <268270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268270#issuecomment-1817859882
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should revert this and carefully do all the updates. The ada ecosystem is kind of closely linked, i.e. XMLADA, GNAT* and GPRBUILD are released simutaneously in matching versions. ada-mode only works with very specific versions of other dependencies each time…
