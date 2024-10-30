From: "robinkrahl" <robinkrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hidapi: 0.14.0 -> 0.14.0.post2
Date: Wed, 30 Oct 2024 23:00:20 +0000
Message-ID: <329704.c2448626615@nixpkgs.nixlore.dev>
In-Reply-To: <329704@nixpkgs.nixlore.dev>
References: <329704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329704#issuecomment-2448626615
X-GitHub-Login: robinkrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak AFAIS this update switched from the libusb backend to the hidraw backend as `HIDAPI_WITH_LIBUSB` is not set during the build.  Is that intentional?  I think it would make sense to use the same backend as the wheels published on PyPI.
