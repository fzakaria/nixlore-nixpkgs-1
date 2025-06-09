From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: tls handshake timeout in 1.24.1
Date: Mon, 09 Jun 2025 10:47:13 +0000
Message-ID: <391635.c2955424454@nixpkgs.nixlore.dev>
In-Reply-To: <391635@nixpkgs.nixlore.dev>
References: <391635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391635#issuecomment-2955424454
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, found the offender: `net.ipv4.ip_no_pmtu_disc=1`
this  has nothing to do with go itself, sorry for disturbance
