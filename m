From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: 0.5.1 -> 0.6.0
Date: Thu, 05 Jun 2025 11:52:41 +0000
Message-ID: <414194.r2900007900@nixpkgs.nixlore.dev>
In-Reply-To: <414194@nixpkgs.nixlore.dev>
References: <414194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414194#pullrequestreview-2900007900
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh yes, this release includes a new metric called `mtr_report_min_loss` which indicates:

>"minimum packet loss (percentage float, 0 to 100) of all reported hubs"

- https://github.com/mgumz/mtr-exporter/releases/tag/0.6.0
- https://github.com/mgumz/mtr-exporter/pull/34

Reviewed-by: jakubgs <jakubgs@users.noreply.github.com>
