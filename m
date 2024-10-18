From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Fri, 18 Oct 2024 19:27:03 +0000
Message-ID: <343204.c2423103725@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2423103725
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased it on the latest master branch and it still works on my machine. I don't know exactly why this is happening on your machine: `platform-linux: wireguard: set-device, message #0 was rejected: Address already in use`
I don't know exactly what to do at the present time regarding this PR. We can also wait until someone else who has ProtonVPN tests it and see if it works as expected, or wait until a new version and see if this is fixed by something in upstream.

That being said, I don't feel comfortable pushing this into master until we have a clear confirmation that the package works as expected for everybody (and hopefully root-cause the previously mentioned issue).
