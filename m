From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-sdr-blog: init at 1.3.4
Date: Sat, 27 Jan 2024 21:53:31 +0000
Message-ID: <283280.c1913346012@nixpkgs.nixlore.dev>
In-Reply-To: <283280@nixpkgs.nixlore.dev>
References: <283280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283280#issuecomment-1913346012
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the substitute should not be necessary. I've removed it. I think the best solution would be supplying rtl-sdr-blog as the rtl-sdr argument.
