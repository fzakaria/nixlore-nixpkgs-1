From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Mon, 25 Nov 2024 16:45:21 +0000
Message-ID: <354451.c2498525564@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2498525564
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The same thing that is required to have `disallowedReferences` here in the first place.

The `disallowedReferences` here doesn’t change anything about the derivation outputs. It just implements an *assertion* that the resulting package doesn’t carry an unnecessary reference to the bootstrap JDK. If it does when `ca-derivations` are turned on, that seems to point to a problem that we shouldn’t just hack around?
