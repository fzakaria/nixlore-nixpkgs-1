From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: improve error handling flags to curl to retry harder
Date: Fri, 06 Dec 2024 17:37:20 +0000
Message-ID: <358042.c2523823575@nixpkgs.nixlore.dev>
In-Reply-To: <358042@nixpkgs.nixlore.dev>
References: <358042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358042#issuecomment-2523823575
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite amenable to this change, because I've encountered flakiness in the area that has caused `nixpkgs-review` to fail, for instance. I've added @NixOS/stdenv as a reviewer since it's a fairly thorough change to expectations.
