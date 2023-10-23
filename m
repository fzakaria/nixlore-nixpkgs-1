From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: housekeeping of packages maintained by lucasew
Date: Mon, 23 Oct 2023 14:35:52 +0000
Message-ID: <262852.c1775349139@nixpkgs.nixlore.dev>
In-Reply-To: <262852@nixpkgs.nixlore.dev>
References: <262852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262852#issuecomment-1775349139
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not run the new test, but I also didn't see any code prone to breakages here.

The thing that broke on the cockpit test is that it wasn't finding the webdriver and firefox. I only had to hardcode it and now it's working.
