From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: apply moraxyc's patch for security problem
Date: Mon, 28 Apr 2025 04:26:22 +0000
Message-ID: <402290.c2833948998@nixpkgs.nixlore.dev>
In-Reply-To: <402290@nixpkgs.nixlore.dev>
References: <402290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402290#issuecomment-2833948998
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the logfile parameter can also be used for arbitrary file writes, further restrictions are needed.
I will submit a more detailed patch shortly to address this and prevent similar issues.
