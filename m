From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add unrar license and use
Date: Tue, 24 Sep 2024 13:48:37 +0000
Message-ID: <341115.r2325335118@nixpkgs.nixlore.dev>
In-Reply-To: <341115@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115#pullrequestreview-2325335118
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I’m still not sure about `redistributable = false;` here. The licence explicitly gives permission to redistribute and the use restrictions are no more onerous than some other licences we consider redistributable in the tree.

One formatting nit. Also, I believe there may be multiple versions of this licence, and I haven’t checked if the same version applies to all these packages.
