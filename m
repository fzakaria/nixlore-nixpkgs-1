From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] arrow-cpp: 17.0.0 -> 18.0.0
Date: Thu, 31 Oct 2024 16:26:26 +0000
Message-ID: <351868.c2450305023@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868#issuecomment-2450305023
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tobim Is there a way to easy get that list from the command line?

You should be able to find all the logs in `~/.cache/nixpkgs-review/pr-351868-<latest-run>/logs`. You have to filter those that built successfully yourself though. `nixpkgs-review` leaves a lot to be desired regarding reporting.
