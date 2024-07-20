From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 3.29.6 -> 3.30.4
Date: Sat, 20 Jul 2024 14:04:07 +0000
Message-ID: <328256.c2241161686@nixpkgs.nixlore.dev>
In-Reply-To: <328256@nixpkgs.nixlore.dev>
References: <328256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328256#issuecomment-2241161686
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kitware/CMake/blob/master/Utilities/cmcurl/lib/macos.c#L33 wants to import SystemConfiguration again.

cc @reckenrode
