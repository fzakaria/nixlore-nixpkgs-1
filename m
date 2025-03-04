From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kinfocenter: failed to load vulkan
Date: Tue, 04 Mar 2025 07:21:48 +0000
Message-ID: <386899.c2696454114@nixpkgs.nixlore.dev>
In-Reply-To: <386899@nixpkgs.nixlore.dev>
References: <386899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386899#issuecomment-2696454114
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I looked into it and it turns out all of Qt Vulkan is broken.  Fix is in https://github.com/NixOS/nixpkgs/pull/386932
