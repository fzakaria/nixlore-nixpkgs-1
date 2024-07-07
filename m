From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd hardening for alertmanager/pushgateway
Date: Sun, 07 Jul 2024 19:03:12 +0000
Message-ID: <325133.c2212540167@nixpkgs.nixlore.dev>
In-Reply-To: <325133@nixpkgs.nixlore.dev>
References: <325133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325133#issuecomment-2212540167
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Yep, simply sticking that `systemd-analyze` in the tests and iterating until there's a balance between security settings and working E2E tests.
