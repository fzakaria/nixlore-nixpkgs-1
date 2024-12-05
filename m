From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nct6687d: 0-unstable-2024-09-02 -> 0-unstable-2024-11-05
Date: Thu, 05 Dec 2024 03:07:12 +0000
Message-ID: <361739.c2518991269@nixpkgs.nixlore.dev>
In-Reply-To: <361739@nixpkgs.nixlore.dev>
References: <361739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361739#issuecomment-2518991269
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I probably don't have the hardware (do you know if it works on Gigabyte B650M? I am struggling to get `sensors` working there)

Anyways, my rule of thumb for kernel module is, we can't test all of them, so if it fixes the build merge the update, keeping them out of date, just makes them not buildable on newer kernels
