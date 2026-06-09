From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP on network bridges
Date: Tue, 09 Jun 2026 14:19:57 +0000
Message-ID: <355450.c4660717314@nixpkgs.nixlore.dev>
In-Reply-To: <355450@nixpkgs.nixlore.dev>
References: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450#issuecomment-4660717314
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just because there is a workaround does not mean it is fixed :D

what we could do is, add an assertion that if it detects dhcp is tryed to be done on a bridge interface in this setup -> error and point to this issue 🤔
