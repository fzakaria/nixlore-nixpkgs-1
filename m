From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to build: iproute2-6.5.0/etc': No such file or directory
Date: Fri, 27 Oct 2023 16:14:53 +0000
Message-ID: <263445.c1783175650@nixpkgs.nixlore.dev>
In-Reply-To: <263445@nixpkgs.nixlore.dev>
References: <263445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263445#issuecomment-1783175650
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to disable the Mullvad module by commenting out ```# services.mullvad-vpn.enable = true;```
Next, I updated to the latest nixpkgs ```NixOS 23.11.20231024.8efd5d1 (Tapir) x86_64``` and it worked with no errors.
Then, I un-commented Mullvad module to activate it again. Then, I rebuilt switch and the error returned.

Thus, it seems the Mullvad module needs to be updated.
