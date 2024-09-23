From: "miraz12" <miraz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-satellite service fails to start
Date: Mon, 23 Sep 2024 10:12:15 +0000
Message-ID: <343921.c2367776865@nixpkgs.nixlore.dev>
In-Reply-To: <343921@nixpkgs.nixlore.dev>
References: <343921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343921#issuecomment-2367776865
X-GitHub-Login: miraz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahaa yes that is exactly it! I am deploying with nixops but when I import nixpks-unstable I specify `x86_64-linux`for my other systems and of course it does not work. Made a separate import for `aarch64-linux` now and it runs as it should! 

Thank you for the quick help and sorry for the noise!
