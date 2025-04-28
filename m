From: "diobrut" <diobrut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: 4.2.12 -> 4.3.4
Date: Mon, 28 Apr 2025 23:21:39 +0000
Message-ID: <402122.c2836993918@nixpkgs.nixlore.dev>
In-Reply-To: <402122@nixpkgs.nixlore.dev>
References: <402122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402122#issuecomment-2836993918
X-GitHub-Login: diobrut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Sorry if this is the wrong place for this, first time on GitHub and really desperate.

When enabling TUN mode, v4.3.4 prompts for root password as expected (unlike v4.2.12 and earlier that just bark at the lack of permissions) but fails trying to do the following:
```
Failed to run chown root:root /nix/store/gjsfydxy70kywkw5kq6calnzsy7vp64l-nekobox-core-4.3.4/bin/nekobox_core code is 256
Failed to run chmod u+s /nix/store/gjsfydxy70kywkw5kq6calnzsy7vp64l-nekobox-core-4.3.4/bin/nekobox_core
```
However, when the program is started by root it functions normally for some reason, but I heard it's a bad practice to do so for GUI applications.  
Can this behaviour be easily fixed in the package or this is a deeper problem?

I know there is an open issue for  Nekoray TUN where you said you can't do much about it, but I was hoping that maybe something has changed since this is a forked version.
