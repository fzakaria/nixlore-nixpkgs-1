From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] redis: 7.2.7 -> 7.4.2
Date: Tue, 22 Apr 2025 13:57:53 +0000
Message-ID: <399462.c2821425535@nixpkgs.nixlore.dev>
In-Reply-To: <399462@nixpkgs.nixlore.dev>
References: <399462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399462#issuecomment-2821425535
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Keep in mind that SSPL is a non-free license, so there's no way around having to build Redis by yourself

That's fine

> valkey is backed by the Linux foundation. What makes you think it's less maintained?

We'll have to see how maintained it stays. Look at freenginx, openbao, yuzu and such projects. They never get the momentum to be a viable fork and be developed as the original project.

> regarding sspl: https://ssplisbad.com/

hmmm, maybe sfl would have been a better choice, but who can talk to the redis developers to reconsider their licensing...
