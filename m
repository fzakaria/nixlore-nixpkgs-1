From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Tue, 11 Jun 2024 16:17:57 +0000
Message-ID: <318673.c2161151154@nixpkgs.nixlore.dev>
In-Reply-To: <318673@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#issuecomment-2161151154
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you explore how hard it would be to do this for vscodium?

VSCodium seems to be a set of patches (which aims to remove some MS branding stuff) combined with a LOT of scripts. 

Patches: https://github.com/VSCodium/vscodium/tree/master/patches

maybe for nixpkgs we can just apply their patches, but not reusing their scripts. Some of them basically look scary:

https://github.com/VSCodium/vscodium/blob/ffd7e631b05feef1b9142adb9e63303549cf4e6c/package_linux_bin.sh#L37
