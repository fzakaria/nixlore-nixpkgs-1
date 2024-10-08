From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.imgtool: remove
Date: Tue, 08 Oct 2024 21:52:11 +0000
Message-ID: <347346.c2400886176@nixpkgs.nixlore.dev>
In-Reply-To: <347346@nixpkgs.nixlore.dev>
References: <347346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347346#issuecomment-2400886176
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are effectively removing the package from python3Packages. We should probably add an alias for that.

Yes, the package is in fact an application (and should not have been put into python3Packages), and is already available as mcuboot-imgtool (which had been accepted in 2023 a few days before this package).

Nobody depends on imgtool in nixpkgs. Some people might have installed it, for example using home-manager. Is there a procedure to migrate to mcuboot-imgtool for them?
