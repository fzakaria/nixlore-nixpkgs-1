From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: warn about changing storageDriver and remove `devicemapper` value
Date: Thu, 14 Dec 2023 20:31:10 +0000
Message-ID: <268979.c1856539005@nixpkgs.nixlore.dev>
In-Reply-To: <268979@nixpkgs.nixlore.dev>
References: <268979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268979#issuecomment-1856539005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, would it be better to assert the value instead and throw an error if the docker version is 23 or newer and devicemapper is used?

I should have come up with this in the first place.
