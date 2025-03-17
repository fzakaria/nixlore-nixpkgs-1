From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Can't declare devices in nixos config unless overrideDevice is false
Date: Mon, 17 Mar 2025 19:32:27 +0000
Message-ID: <326704.c2730618068@nixpkgs.nixlore.dev>
In-Reply-To: <326704@nixpkgs.nixlore.dev>
References: <326704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326704#issuecomment-2730618068
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so looking at my Syncthing UI in the browser, I can see the way the CSRF handling is completely different than `X-API-Key` that the script is trying to do. Not sure if it's alternative method, or it just no longer works, or never worked.
