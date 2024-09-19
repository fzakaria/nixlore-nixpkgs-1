From: "SrTobi" <SrTobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Geoclue2 should enable services.avahi
Date: Thu, 19 Sep 2024 01:54:02 +0000
Message-ID: <329522.c2359816867@nixpkgs.nixlore.dev>
In-Reply-To: <329522@nixpkgs.nixlore.dev>
References: <329522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329522#issuecomment-2359816867
X-GitHub-Login: SrTobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, sorry for sitting on it for so long. I just tried to debug this again and now I am not able at all to get any location via geoclue. I'm pretty sure it's because of the deactivation of the Mozilla service.

Curious thing is how I got a location at the time when I opened the issue. Nmea is enabled, but I cannot tell whether the location came from there (though maybe activating avahi made that work... idk).
I guess I will use `location.provider = "manual"` for now.
