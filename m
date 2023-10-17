From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: disable mbrola by default because it is very big
Date: Tue, 17 Oct 2023 11:28:07 +0000
Message-ID: <261281.c1766220766@nixpkgs.nixlore.dev>
In-Reply-To: <261281@nixpkgs.nixlore.dev>
References: <261281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261281#issuecomment-1766220766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we keep mbrola but move the voices files to specific outputs instead, and then let the user add it to env using `XDG_DATA_DIRS`?

That would be a great solution but I currently don't have the time to write such a module but I would really appreciate it if someone would do that.
