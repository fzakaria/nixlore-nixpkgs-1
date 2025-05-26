From: "nicolasdumitru" <nicolasdumitru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.kernels.linux_6_14: wifi (hospot) connections fail
Date: Mon, 26 May 2025 17:10:46 +0000
Message-ID: <409858.c2910292333@nixpkgs.nixlore.dev>
In-Reply-To: <409858@nixpkgs.nixlore.dev>
References: <409858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409858#issuecomment-2910292333
X-GitHub-Login: nicolasdumitru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested my hardware using Windows and the diagnostic tool in the BIOS. I can confirm that this is not a hardware defect but a driver bug, as I was unable to reproduce the issue on Windows. After reinstalling NixOS, I also tested the hotspot connection and was able to reproduce the bug on version 6.14.8.

If relevant, I’d also like to note that my laptop cannot detect my phone’s 6GHz Wi-Fi hotspot. However, after changing the hotspot setting to 5GHz, the network was detected instantly.
