From: "rishid" <rishid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: package is not using option extraUpFlags
Date: Thu, 18 Apr 2024 23:17:16 +0000
Message-ID: <276912.c2065471358@nixpkgs.nixlore.dev>
In-Reply-To: <276912@nixpkgs.nixlore.dev>
References: <276912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276912#issuecomment-2065471358
X-GitHub-Login: rishid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think that is adequate as you can run tail scale as server just fine without `authkey` argument. An `authkey` is only valid for up to 90 days.
