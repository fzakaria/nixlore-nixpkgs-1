From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix appliance-repart-image NixOS VM test
Date: Sun, 28 Jan 2024 01:18:32 +0000
Message-ID: <284174.c1913398219@nixpkgs.nixlore.dev>
In-Reply-To: <284174@nixpkgs.nixlore.dev>
References: <284174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284174#issuecomment-1913398219
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that repart is creating a valid 4K sector size image, the image can be used to create a loopback device with `losetup --sector-size=4096` and used just fine.
