From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions are built questionably
Date: Sat, 16 Dec 2023 18:50:21 +0000
Message-ID: <274579.c1858905703@nixpkgs.nixlore.dev>
In-Reply-To: <274579@nixpkgs.nixlore.dev>
References: <274579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274579#issuecomment-1858905703
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see your issue. See also #271800 for documentation improvements.

The issue with providing your function is that it requires information about how to "resolve" naming conflicts in the case that two different extensions have the same short name. I would have to double-check that this information is still valid for older extensions in all cases. Apart from that, this might be feasible.
