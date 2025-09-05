From: "Jeffrey04" <Jeffrey04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv: 1.50.0 fails its test-suite on macOS, breaking nix-darwin builds
Date: Fri, 05 Sep 2025 02:15:40 +0000
Message-ID: <403235.c3256843303@nixpkgs.nixlore.dev>
In-Reply-To: <403235@nixpkgs.nixlore.dev>
References: <403235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403235#issuecomment-3256843303
X-GitHub-Login: Jeffrey04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only started seeing this problem on Monday for both unstable and 25.05 when I start a dev shell and rebuild my home-manager config. It was pulling a huge chunk of files and attempt to build ~1500 packages, and eventually failed because libuv fail to build (likely failing the same test as well). But it was working fine last week.

I am on Intel Mac though
