From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Mon, 04 Nov 2024 20:38:38 +0000
Message-ID: <351647.c2455656053@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2455656053
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @gepbird,

I've checked and at least on Wayland it didn't seem to make a difference to any of those issues.

I've also just switched to X11 to test and it looks like:
1. The Screen identifier does go to each screen correctly.
2. In the `Work area` tab and `Customize screen area` option, the monitors are displayed correctly as you can see in this screenshot:
![image](https://github.com/user-attachments/assets/709819c2-cfa2-4a57-aff6-6f9f5c3e8f60)
So I can only assume something on Wayland is stopping the app from capturing the screen content.
3. The rotation labels still disappear when the window is focused so it might be worth checking if that is a bug with the app on other distros.

Everything else seems to work fine like it does on Wayland.
