From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chawan: `mancha -k` doesn't find results
Date: Fri, 04 Oct 2024 12:55:01 +0000
Message-ID: <346082.c2393645621@nixpkgs.nixlore.dev>
In-Reply-To: <346082@nixpkgs.nixlore.dev>
References: <346082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346082#issuecomment-2393645621
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this thing reusing the man-db caches to search for man pages? If so, it probably can't find NixOS caches, man-db as well had to be patched to work correctly.
