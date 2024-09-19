From: "99linesofcode" <99linesofcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Geoclue2 should enable services.avahi
Date: Thu, 19 Sep 2024 06:42:39 +0000
Message-ID: <329522.c2360120235@nixpkgs.nixlore.dev>
In-Reply-To: <329522@nixpkgs.nixlore.dev>
References: <329522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329522#issuecomment-2360120235
X-GitHub-Login: 99linesofcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, sorry for sitting on it for so long. I just tried to debug this again and now I am not able at all to get any location via geoclue. I'm pretty sure it's because of the deactivation of the Mozilla service.
> 
> Curious thing is how I got a location at the time when I opened the issue. Nmea is enabled, but I cannot tell whether the location came from there (though maybe activating avahi made that work... idk).
> I guess I will use `location.provider = "manual"` for now.

If it helps, myself and others have gotten geoclue2 to work by changing the provider:

https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-2320523312
