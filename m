From: "thedaringdev" <thedaringdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] brave: add aarch64-linux support
Date: Thu, 21 Mar 2024 21:36:38 +0000
Message-ID: <296659.c2013819934@nixpkgs.nixlore.dev>
In-Reply-To: <296659@nixpkgs.nixlore.dev>
References: <296659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296659#issuecomment-2013819934
X-GitHub-Login: thedaringdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I run Brave's `update.sh` script on my x86 computer, the version and x86 hash get updated, but the arm hash is not. I do not currently know the right way to address that.

I've adapted the `signal-desktop` method to supporting both architectures. This includes the update script.  Let me know if this works. I'm not sure exactly how to run the update script locally.
