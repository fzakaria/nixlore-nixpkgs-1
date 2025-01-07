From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Tue, 07 Jan 2025 11:33:49 +0000
Message-ID: <368138.r2534112330@nixpkgs.nixlore.dev>
In-Reply-To: <368138@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#pullrequestreview-2534112330
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I think this derivation would make more sense if it was 2 separate files instead, one for `rquickshare` and another for `rquickshare-legacy`. Having everything in one makes the things more complicated for no reason.

> so I decided to try the legacy one (it didn't work too)

If legacy is not working please just remove it.
