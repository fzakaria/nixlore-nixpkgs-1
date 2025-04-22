From: "andi242" <andi242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Tue, 22 Apr 2025 17:05:08 +0000
Message-ID: <374771.c2821956093@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2821956093
X-GitHub-Login: andi242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andi242 You are building against your nixpkgs which is why the test faild (old `hwdata`). If you do it the overlay way (the comment I linked above) it should work cause the flake will use the locked nixpkgs.

struggling it out now, thanks for the hint!
I feel a bit dumb because that is a so much more elegant way to do. :smiling_face_with_tear: 

/edit 

built without issues. :white_check_mark:
