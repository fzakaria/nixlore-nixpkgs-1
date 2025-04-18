From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Fri, 18 Apr 2025 21:40:45 +0000
Message-ID: <395113.c2816237485@nixpkgs.nixlore.dev>
In-Reply-To: <395113@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#issuecomment-2816237485
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be very cool if we could include pictures somehow, that would make the dry numbers report more interactive
I.e. allow people to intuitively spot spikes / irregularities

(Numbers only as examples)
![nrThunks](https://github.com/user-attachments/assets/1cbdd454-ac45-4c30-89bf-0dd16a350ee2)

If someone detects a change in thunk 1_3 that is still a little abstract. We could also show what this thunk contains
e.i. 21k packages from "ac..." - "bg..." (I assumed the chunks are sorted, because attribute sets are sorted)
