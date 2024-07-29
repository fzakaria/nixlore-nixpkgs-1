From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: mark as broken on darwin
Date: Mon, 29 Jul 2024 00:16:29 +0000
Message-ID: <312987.c2254723018@nixpkgs.nixlore.dev>
In-Reply-To: <312987@nixpkgs.nixlore.dev>
References: <312987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312987#issuecomment-2254723018
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im presuming the qtwebengine doc may be out of date then, it still states SDK 11 for 6.7.x 🤔

It’s possible to support deploying to an older release while requiring a newer SDK to build. The 12.3 SDK was added to nixpkgs recently, so I wonder if it’s possible to build QtWebEngine again. It’s also possible there was an incompatibility with the old tooling. cctools and ld64 were both updated recently to the same versions that are shipped in Xcode 15.
