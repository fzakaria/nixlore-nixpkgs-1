From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: add backdoor based on systemd-ssh-proxy & AF_VSOCK
Date: Sat, 26 Apr 2025 09:47:29 +0000
Message-ID: <392030.c2832000320@nixpkgs.nixlore.dev>
In-Reply-To: <392030@nixpkgs.nixlore.dev>
References: <392030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392030#issuecomment-2832000320
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc this would be the next one in line: it essentially adds an optional SSH backdoor that can be used on interactive runs, based on AF_VSOCK (so you can skip key management and don't need to modify the networking for the test which is probably useful on networking-related testcases).

I don't really know Darwin, so I can't say how easy/hard it'd be to get it to run there.
