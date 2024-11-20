From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Wed, 20 Nov 2024 03:34:56 +0000
Message-ID: <347350.c2487279467@nixpkgs.nixlore.dev>
In-Reply-To: <347350@nixpkgs.nixlore.dev>
References: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-2487279467
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, the workaround isn't needed, since we can  override the `nativeMessagingHosts` parameter in the derivation; at least, that is the proper way to install the native messaging host if you want it located at the equivalent of `/usr/lib`

PS with my testing, I don't need the symlink. It seems that librewolf has changed it so that they look at `.mozilla` too.
