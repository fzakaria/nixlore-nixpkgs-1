From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zip: fix build with GCC 14
Date: Mon, 25 Nov 2024 15:08:39 +0000
Message-ID: <359020.c2498281240@nixpkgs.nixlore.dev>
In-Reply-To: <359020@nixpkgs.nixlore.dev>
References: <359020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359020#issuecomment-2498281240
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... I was apparently foolish enough to assume that "no more of the new warnings" = "fixed zip package".
This fix is still not enough. I will investigate further.

There is no maintained fork of zip, right?
