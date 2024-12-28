From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdwg: add patches to make it compile on recent gcc versions
Date: Sat, 28 Dec 2024 16:39:09 +0000
Message-ID: <368670.c2564376385@nixpkgs.nixlore.dev>
In-Reply-To: <368670@nixpkgs.nixlore.dev>
References: <368670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368670#issuecomment-2564376385
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll submit a patch to remove the dependency from the WiVRn derivation, which will remove it from Envision's FHSEnv. Given that nothing uses it, it isn't maintained anymore, and it doesn't even build without significant patches, I think it's probably worth removing from nixpkgs.
