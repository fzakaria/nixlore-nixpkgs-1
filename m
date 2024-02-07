From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir.lv2: use new src
Date: Wed, 07 Feb 2024 16:45:02 +0000
Message-ID: <286798.c1932455107@nixpkgs.nixlore.dev>
In-Reply-To: <286798@nixpkgs.nixlore.dev>
References: <286798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286798#issuecomment-1932455107
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably naming the package with `ir.lv2` is not a good idea, since `ir` would then be an attrset without `recurseForDerivations = true`?
