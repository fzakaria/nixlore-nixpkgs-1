From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit: 3.10.3 -> 3.11.0
Date: Tue, 03 Dec 2024 11:53:13 +0000
Message-ID: <361332.c2514342285@nixpkgs.nixlore.dev>
In-Reply-To: <361332@nixpkgs.nixlore.dev>
References: <361332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361332#issuecomment-2514342285
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo Thanks for your review. The backport to stable is not desired. This update is quite too big. Gerrit 3.10 is still maintained and will receive point releases, and the current one already includes the security fixes.
