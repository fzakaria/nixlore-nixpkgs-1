From: "StayBlue" <StayBlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia disable Open GPU doesn't seem to work on latest Nvidia package (555.58)
Date: Tue, 02 Jul 2024 04:45:22 +0000
Message-ID: <323886.c2201905917@nixpkgs.nixlore.dev>
In-Reply-To: <323886@nixpkgs.nixlore.dev>
References: <323886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323886#issuecomment-2201905917
X-GitHub-Login: StayBlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When setting open = false;, it should disable the GSP firmware.
> 
> This definitely is wrong, if using the open driver the firmware is required, but in theory using the GSP with the proprietary driver will free up resources that the CPU/driver would normally handle.
> 
> What I can see happening is adding an option to enable/disable the gsp firmware, with additional defaults/validation for the open driver.

I only considered this a bug because the `open = false;` option did what I expected it to do on the 550 series. Setting the kernel parameter as described in the changelog disables the GSP firmware. I can close this issue if this is expected behavior.
