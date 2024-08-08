From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Minor LLVM improvements
Date: Thu, 08 Aug 2024 21:21:54 +0000
Message-ID: <333146.c2276671681@nixpkgs.nixlore.dev>
In-Reply-To: <333146@nixpkgs.nixlore.dev>
References: <333146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333146#issuecomment-2276671681
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra will now build them where it previously didn't

Hydra was building them but when #325175 was merged, the `recurseIntoAttrs` was dropped by accident. This PR restores the `recurseIntoAttrs`.
