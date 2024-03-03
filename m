From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound: checkconf fails when remote-control is enabled
Date: Sun, 03 Mar 2024 23:09:48 +0000
Message-ID: <293001.c1975391356@nixpkgs.nixlore.dev>
In-Reply-To: <293001@nixpkgs.nixlore.dev>
References: <293001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293001#issuecomment-1975391356
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. You're not explicitly setting this option, so you're using the default, which means that this should also be an issue with the nixos test, but it isn't. Can you get the unchecked config file from your store?
