From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxGuestAdditions: fix location of vboxclient.desktop
Date: Tue, 12 Mar 2024 16:53:00 +0000
Message-ID: <295237.c1992122147@nixpkgs.nixlore.dev>
In-Reply-To: <295237@nixpkgs.nixlore.dev>
References: <295237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295237#issuecomment-1992122147
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 packages failed to build:
> 
>     * linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_8.virtualboxGuestAdditions)
> 
>     * linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)
> 
>     * linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)

They also fail on the base branch -- not a regression.
