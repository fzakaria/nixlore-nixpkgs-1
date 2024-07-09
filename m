From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.numpy test failure: AssertionError: Arrays are not almost equal up to 2 ULP (max difference is 3 ULP)
Date: Tue, 09 Jul 2024 15:44:39 +0000
Message-ID: <275626.c2218054652@nixpkgs.nixlore.dev>
In-Reply-To: <275626@nixpkgs.nixlore.dev>
References: <275626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275626#issuecomment-2218054652
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not making a "discourse" account to reply there but as far as I understand it, the gist of it is that it's just generally a bad idea to compare exact floating point numbers because it might not be precise enough to know that 0.(9) = 1.0. I am not willing to go elbow-deep into someone's python to explore what exactly failed there as long as disabling a few tests works around it.
