From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 4.6.1 -> 4.8.0
Date: Sun, 23 Jun 2024 02:48:49 +0000
Message-ID: <321614.c2184403168@nixpkgs.nixlore.dev>
In-Reply-To: <321614@nixpkgs.nixlore.dev>
References: <321614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321614#issuecomment-2184403168
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@freyacodes there have been a lot of changes in the last two version to openCL and thumbnail generation. 

If you suspect something with library.db, you can try and do a few things with sqlite like vacuum. 

You can also blow away the cached thumbnails and let the regenerate, same for the openCL kernels. 

Finally you can diff you nonworking darktablerc vs a fresh one and see what's changed between the two.
