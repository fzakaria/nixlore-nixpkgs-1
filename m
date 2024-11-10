From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: init at 4.0.0.30 (linux) / 4.0.0.5 (darwin)
Date: Sun, 10 Nov 2024 09:40:01 +0000
Message-ID: <354332.c2466662008@nixpkgs.nixlore.dev>
In-Reply-To: <354332@nixpkgs.nixlore.dev>
References: <354332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354332#issuecomment-2466662008
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that both this PR and #354355 are working we have to pick one to go ahead — IMO working with .debs is more convenient than unpacking AppImages (and it also allows us to support Loongarch), and the overall deriv is much simpler this way
