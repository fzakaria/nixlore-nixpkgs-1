From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf_25: 25.2 -> 25.3
Date: Sat, 17 Feb 2024 13:36:25 +0000
Message-ID: <289224.c1950181656@nixpkgs.nixlore.dev>
In-Reply-To: <289224@nixpkgs.nixlore.dev>
References: <289224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289224#issuecomment-1950181656
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kirillrdy thanks for keeping a keen eye on this.

I agree with Gaetan that merging this does not break `protobuf_25.tests`. But also, doesn't fix `protobuf_25.tests`. It just upgrades the Go package. Which was my initial reasoning on this too. (I had been using protobuf in Go, but not Python.)

To show master is already broken:
![image](https://github.com/NixOS/nixpkgs/assets/5861043/fa3ebcdf-a6ea-4306-b578-d987bff8fc41)

So I think, merging this makes sense. As it only affects `protobuf_25`. And does not cause breakage of other things. And if Python part is fixed. It should be fixed for the new version. So it is an advancement still and desirable to have this PR merged.
