From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud-tts: 5.3.0 -> 5.3.1
Date: Sun, 11 Aug 2024 14:35:04 +0000
Message-ID: <333901.r2231829666@nixpkgs.nixlore.dev>
In-Reply-To: <333901@nixpkgs.nixlore.dev>
References: <333901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333901#pullrequestreview-2231829666
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested both `blightmud` and `blightmud-tts` on Linux x86_64. LGTM!
 
Importantly this update unblocks https://github.com/NixOS/nixpkgs/issues/332957 by including the required upstream `time` crate build fix.

Reviewed-by: cpu <cpu@users.noreply.github.com>
