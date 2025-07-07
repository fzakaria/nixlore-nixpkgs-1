From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocdbgapi
Date: Mon, 07 Jul 2025 13:36:49 +0000
Message-ID: <421822.c3045183113@nixpkgs.nixlore.dev>
In-Reply-To: <421822@nixpkgs.nixlore.dev>
References: <421822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421822#issuecomment-3045183113
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe one could patch in the fix described here [doxygen/doxygen#11634 (comment)](https://github.com/doxygen/doxygen/issues/11634#issuecomment-3027000655)?

After looking into this a bit more, unfortunately the above mentioned workaround does not work in this case, since the documentation contains a list within a table, which breaks with the workaround. I don't have the time to look into this in more depth right now, unfortunately.
