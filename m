From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] phoc: 0.31.0 -> 0.35.0
Date: Sat, 03 Feb 2024 03:00:23 +0000
Message-ID: <285487.c1925033496@nixpkgs.nixlore.dev>
In-Reply-To: <285487@nixpkgs.nixlore.dev>
References: <285487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285487#issuecomment-1925033496
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking @tomfitzhenry.

As can be seen from those screenshots, and also from testing on my pinephone configuration, it looks like Phosh has changed the desktop file filtering or something like that. Apps such as Chatty and Calls are not present in the launcher.

The `phosh-mobile-settings` app _does_ appear in the launcher, perhaps because it removes `OnlyShowIn=Phosh;` from the `.desktop` file :thinking:. I will investigate...
