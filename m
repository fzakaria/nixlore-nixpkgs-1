From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: disable sandbox on x86_64-darwin
Date: Mon, 07 Oct 2024 21:23:28 +0000
Message-ID: <346933.c2397924566@nixpkgs.nixlore.dev>
In-Reply-To: <346933@nixpkgs.nixlore.dev>
References: <346933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346933#issuecomment-2397924566
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Thoughts on how to proceed? Yours is arguably the more robust approach (because it preserves the sandbox mode for users). Is it worth preparing ahead of https://github.com/NixOS/nixpkgs/pull/346043, or wait for yours?
