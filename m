From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Mon, 21 Oct 2024 20:58:07 +0000
Message-ID: <288443.c2427704890@nixpkgs.nixlore.dev>
In-Reply-To: <288443@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#issuecomment-2427704890
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've replaced the `HTTP_ADDRESS` variable with `address` and `port` options so that should make it a bit easier to run behind a reverse proxy.

Oh I probably wasn't quite clear. What I meant specifically was having an option that would determine if the HTTP port should be opened in the firewall. I think having the environment variable as before was totally fine, though I also don't mind `address` and `port` ^^
