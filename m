From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.zarr: 2.18.7 -> 3.1.0
Date: Tue, 25 Feb 2025 17:18:36 +0000
Message-ID: <373248.c2682718337@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248#issuecomment-2682718337
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After working a bit with the patch here and with zarr v3 directly, I noticed that many features of it are missing in comparison to version 2.x. Even if the dependencies mentioned in the PR's top comment will adapt to v3, I think we should still have a `zarr2` attribute and perform a gradual transition. Do you think @dotlambda maybe we should at the moment create a `zarr3` (and `zarr2`) attribute(s) and later on handle the dependencies? In a similar fashion to what we did with Numpy.. It would be nice to let Nixpkgs users be able to use `zarr3` if they want to without maintaining a fork. I anticipate that the dependent packages will take time to adapt anyway, also possibly due to missing features.
