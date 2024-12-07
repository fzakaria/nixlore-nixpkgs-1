From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] adjustor: init at 3.6.1
Date: Sat, 07 Dec 2024 18:43:04 +0000
Message-ID: <347279.c2525274191@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279#issuecomment-2525274191
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a good solution, it ought to also conflict with tuned (not yet merged into nixpkgs) and other power management daemons.

Looking into Bazzite, Bazzite masks tuned on handhelds that use adjustor, while it's unmasked on laptops and other devices. Adjustor is only installed on handhelds afaict. I know they have plans for other types of devices but for now it seems like everyone is using tuned or PPD.
