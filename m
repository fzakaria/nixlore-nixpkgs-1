From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] gnomeExtensions.system-monitor-next: Patch to fix runtime errors
Date: Tue, 19 Dec 2023 22:01:09 +0000
Message-ID: <275445.c1863532385@nixpkgs.nixlore.dev>
In-Reply-To: <275445@nixpkgs.nixlore.dev>
References: <275445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275445#issuecomment-1863532385
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The older gnomeExtensions.system-monitor doesn’t work at all with the version of GNOME in 23.11. But leaving it in would be harmless (modulo the confusion of users hunting down which version of the extension actually loads), so if someone with commit privileges wants to remove the second commit from this backport PR, that would also be fine by me.
