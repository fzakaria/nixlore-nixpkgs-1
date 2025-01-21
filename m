From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: earlyoom: not notifying with enableNotifications
Date: Tue, 21 Jan 2025 02:20:57 +0000
Message-ID: <374959.c2603492080@nixpkgs.nixlore.dev>
In-Reply-To: <374959@nixpkgs.nixlore.dev>
References: <374959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374959#issuecomment-2603492080
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, since the entire point of `systembus-notify` is to be able to pass information from the system bus to the user one... it seems like the only possibility is that it's somehow _not_ sending signals on the system bus?
