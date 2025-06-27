From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs-assistant: Could not load the Qt platform plugin
Date: Fri, 27 Jun 2025 16:16:22 +0000
Message-ID: <420500.c3013599620@nixpkgs.nixlore.dev>
In-Reply-To: <420500@nixpkgs.nixlore.dev>
References: <420500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420500#issuecomment-3013599620
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > need to launch with `btrfs-assisstant-launcher`
> 
> Thanks that worked! Is this documented somewhere or am I just blind?

I don't see anything at a quick glance, but knew from contributing upstream a while back. The `.desktop` file calls the launcher https://gitlab.com/btrfs-assistant/btrfs-assistant/-/blob/main/src/btrfs-assistant.desktop?ref_type=heads
