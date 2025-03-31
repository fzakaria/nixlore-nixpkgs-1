From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 31 Mar 2025 18:14:28 +0000
Message-ID: <394068.c2767031176@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2767031176
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have to _disable_ (or relax) the sandbox. I know, weird. But the default nix sandbox profile isn't whitelisting a file that's supposed to be whitelisted. See [#394972](https://github.com/NixOS/nixpkgs/issues/394972)

Mhhm, I'm not quite sure what you mean, but I think the sandbox was disabled by default, i.e., in my initial post?

But thanks for opening the issue, that looks very related! I'll check how I can explicitly add the `$NIX_SSL_CERT_FILE` file to the sandbox, ty!
