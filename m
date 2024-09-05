From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module does not autostart
Date: Thu, 05 Sep 2024 20:16:32 +0000
Message-ID: <339865.c2332556722@nixpkgs.nixlore.dev>
In-Reply-To: <339865@nixpkgs.nixlore.dev>
References: <339865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339865#issuecomment-2332556722
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is expected behavior -- pretty the unit will not start if it's just enabled after the target is reached -- it will either need to be started manually, or the system (or DE) will need to be restarted to re-trigger everything needed for the target.
@Scrumplex thoughts on if this seems reasonable?
