From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 17.2.5 -> 17.2.7
Date: Fri, 04 Oct 2024 07:10:31 +0000
Message-ID: <342765.c2392981614@nixpkgs.nixlore.dev>
In-Reply-To: <342765@nixpkgs.nixlore.dev>
References: <342765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342765#issuecomment-2392981614
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reproduced the failure now on 27e30d177e57d912d614c88c622dcfdb2e6e6515 (current nixos-unstable) -- so I think it's very likely a flaky test/upstream bug/... and it's already present in nixpkgs with 17.2.5. I think we should unblock this.
