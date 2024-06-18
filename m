From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa update broke Vulkan
Date: Tue, 18 Jun 2024 12:17:52 +0000
Message-ID: <320768.c2175961995@nixpkgs.nixlore.dev>
In-Reply-To: <320768@nixpkgs.nixlore.dev>
References: <320768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320768#issuecomment-2175961995
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you need to set `inputs.nixpkgs.follows = "nixpkgs"` on that, or just use the nixpkgs package.
