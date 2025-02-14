From: "0x50F1A" <0x50F1A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: screenshare degradation
Date: Fri, 14 Feb 2025 03:17:56 +0000
Message-ID: <380429.c2658173150@nixpkgs.nixlore.dev>
In-Reply-To: <380429@nixpkgs.nixlore.dev>
References: <380429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380429#issuecomment-2658173150
X-GitHub-Login: 0x50F1A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This likely also causes notifications to improperly interact with notification daemons. Recently `wired` and KDE stopped showing notifications for vesktop and equibop, but overriding to `electron_33` fixes this.
