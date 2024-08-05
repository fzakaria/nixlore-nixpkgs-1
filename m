From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: fix for SMART cmd error
Date: Mon, 05 Aug 2024 22:28:10 +0000
Message-ID: <321854.c2270025990@nixpkgs.nixlore.dev>
In-Reply-To: <321854@nixpkgs.nixlore.dev>
References: <321854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321854#issuecomment-2270025990
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu any update on this? I still think `smartmontools` should still be a requirement of Snapraid, it's also mentioned in the manual:

https://www.snapraid.it/manual - 5.2 - `smart`
