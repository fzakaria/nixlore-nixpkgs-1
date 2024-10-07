From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenSSL-related fixes for staging-next (2024-10-02)
Date: Mon, 07 Oct 2024 13:09:30 +0000
Message-ID: <345998.c2396887746@nixpkgs.nixlore.dev>
In-Reply-To: <345998@nixpkgs.nixlore.dev>
References: <345998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345998#issuecomment-2396887746
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the PR, though, I think that removing 3.2 should be uncontroversial but it could probably use a compatibility alias since it’s already seen a release. `openssl_3_0` is a better name than we have, but I would personally prefer to work on fixing EDK2 so we can just drop it; have we confirmed that those existing pins don’t build fine with an unpinned OpenSSL?
