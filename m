From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Thu, 21 Nov 2024 17:28:04 +0000
Message-ID: <356622.c2491850520@nixpkgs.nixlore.dev>
In-Reply-To: <356622@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#issuecomment-2491850520
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

manually did a check on the subpackages that was included from python3Packages (python312Packages) and the dateutil was indeed incorrect, adjusted to python-dateutil.

so that error you had of ```undefined variable 'dateutil'``` should be gone, but the question on how we make this reproducible behaviours is still open.
