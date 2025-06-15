From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Sun, 15 Jun 2025 12:48:46 +0000
Message-ID: <409766.c2973791413@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#issuecomment-2973791413
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When https://github.com/lomirus/live-server/pull/162 gets released I think we can merge this PR, as no regression is left anymore. I also brought back the error page, by writing the error page to the URL that is opened by the live-server with the `open` input in `devmode`. This of course means that the error page will not show up on a 404 or when the browser was navigated away from the initial page, but I think it's good enough for now.
