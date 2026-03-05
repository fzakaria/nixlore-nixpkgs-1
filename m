From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6 lock-screen: virtual keyboard not working
Date: Thu, 05 Mar 2026 14:16:23 +0000
Message-ID: <303526.c4005372999@nixpkgs.nixlore.dev>
In-Reply-To: <303526@nixpkgs.nixlore.dev>
References: <303526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303526#issuecomment-4005372999
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I take everything back. I see the button only on a system with `services.displayManager.plasma-login-manager.enable` enabled, but no plasma keyboard installed! On my handheld, my config was not correct yet. I fixed that now. As you say I don't see the `Virtual Keyboard` button anymore there when plasma keyboard is installed! And I can use it also on the initial login screen!

Thank you very much for your help, @K900!
