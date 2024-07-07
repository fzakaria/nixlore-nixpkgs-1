From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd hardening for alertmanager/pushgateway
Date: Sun, 07 Jul 2024 13:57:27 +0000
Message-ID: <325133.c2212459807@nixpkgs.nixlore.dev>
In-Reply-To: <325133@nixpkgs.nixlore.dev>
References: <325133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325133#issuecomment-2212459807
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is `systemd-analyze security` now which I didn't knew before this PR added them to the tests.
