From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Installation Issue: Crashes on Launch from nixpkgs-23.11, release-23.11, or unstable Branches.
Date: Sun, 14 Apr 2024 11:10:08 +0000
Message-ID: <278284.c2054012584@nixpkgs.nixlore.dev>
In-Reply-To: <278284@nixpkgs.nixlore.dev>
References: <278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278284#issuecomment-2054012584
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You still need to add in your configuration that you want to enable the opencl runtime for AMD :     

> lib.mkIf config.hardware.amdgpu.opencl 

Else davinci-resolve will not work, I'm just wondering if it's possible to fix this issue either in the package of davinci-resolve since this issue is about this no ?

@nicomem else if it's just about configuring the runtime then this issue should be close IMO
