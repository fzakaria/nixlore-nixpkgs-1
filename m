From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Fri, 28 Jun 2024 08:13:12 +0000
Message-ID: <309100.r2147315806@nixpkgs.nixlore.dev>
In-Reply-To: <309100@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#pullrequestreview-2147315806
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested it and works as expected! You're right, we probably shouldn't adopt the new pnpm tooling until it supports workspaces to save on performance, this builds (approximately) 2x faster with half as much filesize.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
