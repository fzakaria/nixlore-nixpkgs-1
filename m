From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mptcpd: init at 0.13
Date: Mon, 06 Jan 2025 17:27:05 +0000
Message-ID: <355928.c2573573065@nixpkgs.nixlore.dev>
In-Reply-To: <355928@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928#issuecomment-2573573065
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok my bad it lives in `result/libexec/mptcpd` indeed. Is `libexec` something standard I should know of ?
`mptcpize run curl https://check.mptcp.dev/ ` worked as well. Let's merge. We can make mptcpd optional the day someone requires it but let's not preemptively optimize. Ty for the work.
