From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to build: iproute2-6.5.0/etc': No such file or directory
Date: Fri, 27 Oct 2023 17:23:47 +0000
Message-ID: <263445.c1783261908@nixpkgs.nixlore.dev>
In-Reply-To: <263445@nixpkgs.nixlore.dev>
References: <263445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263445#issuecomment-1783261908
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is not Mullvad per say. It is the broken iproute2 module  (```networking.iproute2.enable = true;```).  I will wait until it is merged into the main unstable branch for the fix.
