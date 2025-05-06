From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: Add mdns lib depencency
Date: Tue, 06 May 2025 18:55:44 +0000
Message-ID: <404241.c2855600408@nixpkgs.nixlore.dev>
In-Reply-To: <404241@nixpkgs.nixlore.dev>
References: <404241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404241#issuecomment-2855600408
X-GitHub-Login: paulmiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a duplicate of #396637 

Also, in my testing, both the build and the resulting binary work just fine without the `mdns` package. So I believe it isn't needed.
