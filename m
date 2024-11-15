From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mptcpd: init at 0.13
Date: Fri, 15 Nov 2024 13:59:42 +0000
Message-ID: <355928.c2478908472@nixpkgs.nixlore.dev>
In-Reply-To: <355928@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928#issuecomment-2478908472
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm @matttbe's remark. I think we could merge mptcpd and see for the module later. Testing it might need some work (I have never tested mptcpd in a multihomed setting). Ideally we would have a nixosTest for it but this means someone is using it and motivated enough to write and maintain it. @nim65s ar you going to use the module ?
