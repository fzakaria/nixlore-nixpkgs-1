From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 15 Mar 2025 18:40:41 +0000
Message-ID: <388463.c2726926345@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2726926345
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't wait until I no longer have to use this burning trash heap of a site whose downfall I pray for every single waking second of my life.

petition to go back to mailing lists 🎉 

> unnamed (!!) sections

\*checks my dovecot test conf\*

uh-oh... yeah good point. All of my code relies on the fact that every section is named (except for the keys in that one list), and taking that into account, I don't think my current approach will work. :/

> flatten them into one attrset, try parsing the attr name by splitting on the first space, and allow them to occur in a list so you can have multiple of the same unnamed section which are each a distinct scope.

using strings to combine the section and section name did cross my mind, but I dismissed it as too complex... though with your explanation it makes a lot more sense - I'll give it a shot!
