From: "cch000" <cch000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: allows overriding the default defconfig file
Date: Mon, 10 Feb 2025 20:14:52 +0000
Message-ID: <380281.c2649136292@nixpkgs.nixlore.dev>
In-Reply-To: <380281@nixpkgs.nixlore.dev>
References: <380281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380281#issuecomment-2649136292
X-GitHub-Login: cch000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But ASUS_WMI is set to m in the defconfigFile. So it should also be m in the final config file, right? Basically none of the options that are set in defconfigFile are set in the final config. Not even DRM_AMDGPU
