From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: amdgpu-proprietary
Date: Sun, 17 Mar 2024 11:57:44 +0000
Message-ID: <296585.c2002429473@nixpkgs.nixlore.dev>
In-Reply-To: <296585@nixpkgs.nixlore.dev>
References: <296585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296585#issuecomment-2002429473
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This request is to add a *metapackage* called amdgpu-proprietary, which should install all drivers, libraries related to AMDGPU, assuming they are already available in nixpkgs.
If the packages required, are unavailable, should be added to nixpkgs.

amdgpu-install package linked earlier is just a packaged bash script.
* It just adds AMD's official repository in the system
* And then installs the packages listed in the script. The packages are available in distributions' and/or AMD repos.

In Ubuntu's repo's not all requested packages are available, so the script installs the rest from AMD official repo.
https://repo.radeon.com/

Obviously I am not asking for a third party repo or a flake. The missing packages should be added to nixpkgs.
