From: "rudesome" <rudesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware video driver crashes loading GLX if 3D acceleration is on after upgrading to 24.11
Date: Sat, 07 Dec 2024 19:13:33 +0000
Message-ID: <362294.c2525282769@nixpkgs.nixlore.dev>
In-Reply-To: <362294@nixpkgs.nixlore.dev>
References: <362294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362294#issuecomment-2525282769
X-GitHub-Login: rudesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue after upgrading to 24.11

W10 with VMWare workstation 17.5.2
Disabling `Accelerate 3D graphics` solved the problem
