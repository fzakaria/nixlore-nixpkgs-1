From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Thu, 14 Nov 2024 02:15:46 +0000
Message-ID: <355629.c2475225970@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#issuecomment-2475225970
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest not bothering with any dependencies of Gazebo classic or ROS Noetic, since they both go EOL in January.

I'm not sure what version of ROS my roommate needs, so I'll continue packaging everything in the overlay for the time being.

UPDATE: My roommate is using kinetic and jazzy, so we're good. I'm not sure which versions of the gazebo build tools correspond to which versions of gazebo yet though, so I'll err on the side of adding too much, and then shrinking as needed.
