From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin pymelcloud at 2.5.9
Date: Fri, 31 May 2024 10:16:49 +0000
Message-ID: <316101.c2141707644@nixpkgs.nixlore.dev>
In-Reply-To: <316101@nixpkgs.nixlore.dev>
References: <316101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316101#issuecomment-2141707644
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see that this constant is available on branch 2.5.x: 

https://github.com/vilppuvuorinen/pymelcloud/blob/v2.5.x/pymelcloud/atw_device.py#L42

But not on the master:

https://github.com/vilppuvuorinen/pymelcloud/blob/master/pymelcloud/atw_device.py#L48
