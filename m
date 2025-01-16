From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: improve error handling flags to curl to retry harder
Date: Thu, 16 Jan 2025 19:24:27 +0000
Message-ID: <358042.r2557084515@nixpkgs.nixlore.dev>
In-Reply-To: <358042@nixpkgs.nixlore.dev>
References: <358042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358042#pullrequestreview-2557084515
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm saying yes with the right to revert. I tried a bunch of `src` rebuilds with `fetchurl` and I don't see any regressions.

Anyone feel strongly this should not happen? If not, I plan to merge in the next day or so.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
