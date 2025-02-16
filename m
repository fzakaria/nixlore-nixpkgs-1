From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.7.5 -> 0.8.0
Date: Sun, 16 Feb 2025 16:39:49 +0000
Message-ID: <382616.c2661516539@nixpkgs.nixlore.dev>
In-Reply-To: <382616@nixpkgs.nixlore.dev>
References: <382616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382616#issuecomment-2661516539
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might also want to consider turning on `withGoolm` by default at this point, so the package can be used out of the box without having to allow insecure packages again. I have been using it on my own instance without any issues thus far.

Edit: I've enabled goolm by default in e99f08f0a932 now, let me know if we want to keep this change @Ma27
Edit 2: Another reason for moving from libolm to goolm by default is that breaking changes concerning libolm (such as https://github.com/NixOS/nixpkgs/pull/381493) now slip into nixpkgs much easier, since it's not built by hydra anymore
