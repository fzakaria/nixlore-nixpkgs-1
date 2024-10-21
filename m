From: "snaar" <snaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam, xivlauncher: Time in game for FFXIV (XIVLauncher) and FFXI (steam) is incorrectly reported
Date: Mon, 21 Oct 2024 03:31:08 +0000
Message-ID: <279893.c2425494053@nixpkgs.nixlore.dev>
In-Reply-To: <279893@nixpkgs.nixlore.dev>
References: <279893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279893#issuecomment-2425494053
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, seems like this has possibly been fixed back in 2018 via #44602 but I can't seem to find this code anymore. Maybe it's time to put it back? Just "unset TZ" also seems to be okay in my case at least.
