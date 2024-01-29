From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: photoprism nixos module: cannot use /var/lib/photoprism/photoprism-manage
Date: Mon, 29 Jan 2024 13:57:02 +0000
Message-ID: <284084.c1914747516@nixpkgs.nixlore.dev>
In-Reply-To: <284084@nixpkgs.nixlore.dev>
References: <284084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284084#issuecomment-1914747516
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have a look at [#207567 (comment)](https://github.com/NixOS/nixpkgs/pull/207567#issuecomment-1799985107)
> 
> PRs are welcome.

Here is the [original comment](https://github.com/NixOS/nixpkgs/pull/207567#issuecomment-1367963999) he's referring.

So basically we could change the `photoprism-manage` script to grab the UID of the photoprism user and the PID of the systemd service and then execute the `photoprism` binary?
