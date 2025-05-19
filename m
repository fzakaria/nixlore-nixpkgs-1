From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Mon, 19 May 2025 10:44:38 +0000
Message-ID: <287923.c2890543457@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2890543457
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't very much aware of `lib.optionals` tbh. I replaced `lib.optional` with `lib.optionals` in my PR: https://github.com/fsnkty/nixpkgs/pull/3/commits/f1fde6c0613043168f83892be55aedd74e6178ae. I think it's a bit easier to understand indeed. But up to @fsnkty if they want to go with this change or not. 

Hopefully we can get this merged soon.
