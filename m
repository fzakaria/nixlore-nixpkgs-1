From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashFHS: bypass by-name check
Date: Wed, 19 Feb 2025 09:10:25 +0000
Message-ID: <383280.c2667996133@nixpkgs.nixlore.dev>
In-Reply-To: <383280@nixpkgs.nixlore.dev>
References: <383280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383280#issuecomment-2667996133
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem was ignored in the original PR to master, so I think it would also be fine to ignore for staging. Check the logs of the failing CI check to see whether it  would break when merged (if it's just this, it shouldn't)
