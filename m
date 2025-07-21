From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Mon, 21 Jul 2025 14:23:15 +0000
Message-ID: <424406.c3097001597@nixpkgs.nixlore.dev>
In-Reply-To: <424406@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#issuecomment-3097001597
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I think you can swith `buildGoModule rec `{ to `buildGoModule finalAttrs {`

Best Regards
