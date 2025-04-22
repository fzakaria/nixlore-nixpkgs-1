From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add libcbor to enable building nitro-enclave machine type
Date: Tue, 22 Apr 2025 12:51:21 +0000
Message-ID: <400365.c2821232788@nixpkgs.nixlore.dev>
In-Reply-To: <400365@nixpkgs.nixlore.dev>
References: <400365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400365#issuecomment-2821232788
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc: @alyssais 

The previous version bump to 9.2.0 did not include this new machine type enabled by default in qemu >= 9.2.0 because libcbor was not included in the build. This small patch adds libcbor to the build inputs so that it is enabled.
