From: "addy419" <addy419@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asusd-user service fails to start - core dump
Date: Mon, 18 Mar 2024 08:40:33 +0000
Message-ID: <296743.c2003207480@nixpkgs.nixlore.dev>
In-Reply-To: <296743@nixpkgs.nixlore.dev>
References: <296743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296743#issuecomment-2003207480
X-GitHub-Login: addy419
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please post the backtrace.

Yes, that's what I planned to do from the start, but I'm not sure how to do that for a systemd service. Asusd refuses to run as a standard process, and systemd status has no backtrace.
