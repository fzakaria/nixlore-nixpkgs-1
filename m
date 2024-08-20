From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin shows `install: skipping file '/dev/fd/63', as it was replaced while being copied` when building derivations
Date: Tue, 20 Aug 2024 03:02:36 +0000
Message-ID: <335016.c2297872782@nixpkgs.nixlore.dev>
In-Reply-To: <335016@nixpkgs.nixlore.dev>
References: <335016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335016#issuecomment-2297872782
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a fix in the works but unfortunately it will have to go through the staging build cycle, so it’ll be a few weeks before the message goes away. It should be harmless though.

(It’s a Darwin kernel bug, for what it’s worth.)
