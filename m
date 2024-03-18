From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: don't pass -march to swiftc
Date: Mon, 18 Mar 2024 11:01:33 +0000
Message-ID: <296082.c2003609919@nixpkgs.nixlore.dev>
In-Reply-To: <296082@nixpkgs.nixlore.dev>
References: <296082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296082#issuecomment-2003609919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that this needs to be propagated to downstream packages using Swift, for example #296878.

that's not good. so this change fixed the swift build but all downstream packages are still broken. will need to find a better solution.
