From: "maddiemort" <maddiemort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Fri, 20 Oct 2023 08:30:44 +0000
Message-ID: <261820.c1772307446@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1772307446
X-GitHub-Login: maddiemort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I read the log correctly, the error occurs when building NodeJS.

I'm really confused about this now. My *own* original gist doesn't contain the same log I was expecting it to, looking back. You're right that the original log reflects a build failure in the `nodejs` package, but what I was seeing (and what I'm back to now) is a failure in `iosevka-custom`, not `nodejs`. [Here's a fresh log](https://gist.github.com/nerosnm/02f7f966093c18b8baa7d125453a87e2).

Edit: also, sorry, I can't find any interface to `nix log` that will let/help me remove the ANSI colour codes from that log.
