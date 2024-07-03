From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.f3d: 2.4.0 -> 2.5.0
Date: Wed, 03 Jul 2024 00:48:47 +0000
Message-ID: <324022.r2155135359@nixpkgs.nixlore.dev>
In-Reply-To: <324022@nixpkgs.nixlore.dev>
References: <324022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324022#pullrequestreview-2155135359
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f3d is now build in headless mode

https://github.com/f3d-app/f3d/blob/5a677627550e78a3ae86db8808a45e62115e24f5/application/F3DStarter.cxx#L701

caused by 

https://github.com/f3d-app/f3d/blob/5a677627550e78a3ae86db8808a45e62115e24f5/application/CMakeLists.txt#L90-L92

I'm about traveling, and my computer time is touch and go. Anyone interested?
