From: "proninyaroslav" <proninyaroslav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libretrack
Date: Sun, 19 Jan 2025 07:36:09 +0000
Message-ID: <317043.c2600741430@nixpkgs.nixlore.dev>
In-Reply-To: <317043@nixpkgs.nixlore.dev>
References: <317043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317043#issuecomment-2600741430
X-GitHub-Login: proninyaroslav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@genga898 
It seems that the problem is in the part of the code responsible for notifications. On Linux, [Desktop Notifications Specification](https://specifications.freedesktop.org/notification-spec/latest/) i is used, and messages are sent via D-Bus (usually libnotify). I will try to compile it manually on NixOS. It is possible that its support requires additional patches.
