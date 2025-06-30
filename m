From: "davidscherer" <davidscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: WINEPREFIX doesn't auto upgrade due to failing timestamp check
Date: Mon, 30 Jun 2025 14:26:53 +0000
Message-ID: <321334.c3019382960@nixpkgs.nixlore.dev>
In-Reply-To: <321334@nixpkgs.nixlore.dev>
References: <321334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321334#issuecomment-3019382960
X-GitHub-Login: davidscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about a wrapper shell script which stores the _path_ of wine.inf in a .update-nixpath file and runs `wineboot --update` if it doesn't match?
