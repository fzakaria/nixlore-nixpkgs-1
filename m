From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/taskserver: fix systemd shellcheck warning
Date: Tue, 31 Dec 2024 10:02:38 +0000
Message-ID: <369509.c2566305919@nixpkgs.nixlore.dev>
In-Reply-To: <369509@nixpkgs.nixlore.dev>
References: <369509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369509#issuecomment-2566305919
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we wait for the test?

I think the only test outstanding is the aarch64-darwin test. Since Darwin doesn't run systemd – the x86_64-darwin test has already come back as neutral – I can only assume the aarch64 version will as well. I don't think there's particular harm waiting for the test, but I don't think it's necessary.
