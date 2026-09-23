From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cloudflared` service goes down until manually restarted after an outage
Date: Wed, 23 Sep 2026 05:27:16 +0000
Message-ID: <365275.c5789584841@nixpkgs.nixlore.dev>
In-Reply-To: <365275@nixpkgs.nixlore.dev>
References: <365275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365275#issuecomment-5789584841
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue, and the `RestartSec` trick fixed it. Is there a reason this isn't in the module? Is this not a common issue?
