From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-horizon-client: Can't see yubikey piv
Date: Mon, 05 Jan 2026 22:39:07 +0000
Message-ID: <417330.c3712330494@nixpkgs.nixlore.dev>
In-Reply-To: <417330@nixpkgs.nixlore.dev>
References: <417330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417330#issuecomment-3712330494
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be able to work, you can tell the client not to validate the certificate and just ignore them.
Under Settings:
https://github.com/user-attachments/assets/71dda49f-d441-4abd-84c9-18904b50da87

I am using `VMware Horizon Client 2406 Build 8.13.0 (9995429239)` under NixOS 25.05.

I tried the new Omnissa Client with NixOS 25.11 and it worked inside VirtualBox, but when I tried to upgrade the host system, the Omnissa Client would not reopen after the login process finishes in the browser, and I did not see any errors in the console. This is keeping me from updating to NixOS 25.11.
