From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Mon, 22 Sep 2025 20:52:43 +0000
Message-ID: <293498.c3321453199@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-3321453199
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@auscyber I just had a talk with @afh and the preliminary conclusion is, that we probably want both, fetchers and install `binaryPackage` as it allows us to expose arguments with the fetchers that give us a very uniform result, while removing much of the magic this module currently has, while still giving us enough control to provide a really short derivation.
