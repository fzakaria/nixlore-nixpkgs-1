From: "krostar" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: fix config validation to avoid check at build time
Date: Mon, 10 Feb 2025 11:13:58 +0000
Message-ID: <375886.c2647676829@nixpkgs.nixlore.dev>
In-Reply-To: <375886@nixpkgs.nixlore.dev>
References: <375886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375886#issuecomment-2647676829
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @philpennock,

I'd appreciate it if you could take another look at this PR when you have a moment. I've tried to address your previous concerns, please tell me if some persist I can maybe help addressing them.

This change feels critical to get merged soon as it currently breaks NATS configurations that rely on dynamic content (like TLS files generated at runtime), which seems to be a common use case.

Please let me know if you have any further questions or concerns.

Thanks!
