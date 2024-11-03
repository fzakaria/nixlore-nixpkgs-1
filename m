From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Sun, 03 Nov 2024 17:58:15 +0000
Message-ID: <352287.c2453512338@nixpkgs.nixlore.dev>
In-Reply-To: <352287@nixpkgs.nixlore.dev>
References: <352287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352287#issuecomment-2453512338
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for doing this. i agree that this package could have been handled better. I had initially wanted to just update the hash downloads because of the complexity of this build, but instead we went with the full build approach.

> What errors? Which subcommands?

My concern at the time was that building had a few issues on darwin, I didn't have any darwin devices at the time to explore more fully. I was able to get darwin to build but it was unclear if it would have been fully functional. It was suggested to just disallow darwin instead and so I went with that.
