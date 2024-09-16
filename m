From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.lang*: update
Date: Mon, 16 Sep 2024 20:16:13 +0000
Message-ID: <341921.c2353866001@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921#issuecomment-2353866001
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I think I nailed the issue down to an interaction between `lanchain-chroma` and `chromadb`. There seems to be already an upstream issue https://github.com/chroma-core/chroma/issues/2687

However there is currently no release with a fix.
