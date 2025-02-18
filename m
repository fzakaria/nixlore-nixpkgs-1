From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib_4: 4.5.5 -> 4.6
Date: Tue, 18 Feb 2025 21:40:48 +0000
Message-ID: <372230.c2666987906@nixpkgs.nixlore.dev>
In-Reply-To: <372230@nixpkgs.nixlore.dev>
References: <372230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372230#issuecomment-2666987906
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hamlib 4.6 breaks grig. Two issues that discuss the problem are referenced at the beginning of this this thread.
The Hamlib maintainer prefers that grig gets updated instead of addressing the problem in Hamlib itself.
I would suggest to just update Hamlib and patch grig as needed (in a separate PR).
