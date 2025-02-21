From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Rework package and init module
Date: Fri, 21 Feb 2025 07:15:19 +0000
Message-ID: <383510.c2673768408@nixpkgs.nixlore.dev>
In-Reply-To: <383510@nixpkgs.nixlore.dev>
References: <383510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383510#issuecomment-2673768408
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add changelog entries for the recent module additions?

I wonder if the change of group should be listed as a breaking change? Or just be mentioned in the "add module" entry? I can imagine people having set up the plugdev group on servers (headless) and have their workload broken by the upgrade. I use plugdev, but on workstations, so the uaccess rule would handle it for me.
