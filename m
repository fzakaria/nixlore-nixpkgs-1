From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpm-cmake: Set CURRENT_CPM_VERSION; adopt; format
Date: Tue, 12 Nov 2024 07:03:02 +0000
Message-ID: <354654.c2469749795@nixpkgs.nixlore.dev>
In-Reply-To: <354654@nixpkgs.nixlore.dev>
References: <354654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354654#issuecomment-2469749795
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to set a cmake flag for this instead?

No. IIUC this would require every derivation that depends on cpm-cmake to set the flag. Also, it isn't the appropriate tool to use. The version should just be defined to be the version, instead of set to the development default and overridden at runtime.
