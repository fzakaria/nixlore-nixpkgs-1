From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Wed, 18 Jun 2025 11:00:28 +0000
Message-ID: <409766.r2938747636@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#pullrequestreview-2938747636
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested, works. Maybe remove the verbose output.


It would be so cool to have a live build log, because I use the tool for rather expensive evaluations and it's kind of annoying to have it look like nothing happens for a couple of seconds. This is where the partial HTML would actually help, but I'm not sure whether it would actually work the way I imagine. In any case, that's just daydreaming about a follow-up.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>
