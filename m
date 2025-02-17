From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Mon, 17 Feb 2025 16:26:44 +0000
Message-ID: <351647.c2663586823@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2663586823
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to hear the basics work for you! I assume for that version I need an XP-Pen account:

![2025-02-17_17-12](https://github.com/user-attachments/assets/1fbdfec9-0f94-4165-b37b-24d225005332)

I'm not sure how the bluetooth and wayland support could be improved packaging wise if it's even possible.

I still recommend `opentabletdriver` in case you're using a supported tablet, recently they added support for a few XP-Pen tablets.
