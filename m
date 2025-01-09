From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Thu, 09 Jan 2025 07:32:01 +0000
Message-ID: <371078.c2579343260@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2579343260
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will change executable name to `Celeste` after #371770 is merged.

The ARM support doesn't seem promising because the builder needs to fetch fmod libraries somehow, which requires an account. Though this whole process of registration and downloading can possibly be [automated](https://github.com/pixelomer/Celeste-ARM64/blob/5d009fe9d42c1fddfa91feb2fc481dca1012d574/download-fmod.sh#L48-L91), this is probably against the TOS. Also, considering that I don't have an ARM device to test in the first place, I probably won't bother.
