From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: use electron instead of deprecated electron_28
Date: Mon, 17 Jun 2024 08:28:52 +0000
Message-ID: <320474.r2122240303@nixpkgs.nixlore.dev>
In-Reply-To: <320474@nixpkgs.nixlore.dev>
References: <320474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320474#pullrequestreview-2122240303
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

mattermost-desktop seems to [use](https://github.com/mattermost/desktop/blob/v5.8.1/package.json#L19) electron 29. So let's try 30.

Reviewed-by: leona-ya <leona-ya@users.noreply.github.com>
