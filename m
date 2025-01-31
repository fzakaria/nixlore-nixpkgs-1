From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.1.4 -> 7.1.6a
Date: Fri, 31 Jan 2025 05:06:57 +0000
Message-ID: <376135.c2626313224@nixpkgs.nixlore.dev>
In-Reply-To: <376135@nixpkgs.nixlore.dev>
References: <376135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376135#issuecomment-2626313224
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 7.1.4 patch for the kvm backend does not apply on the 7.1.6 source code of virtualbox. Hence, pinning an older version of the patch would not have helped.

That's why I suggest the version of kvm variant should be pinned in case the latest version cannot apply the kvm patch. The update breaks those who rely on the kvm variant.
