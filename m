From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Fri, 11 Oct 2024 07:37:39 +0000
Message-ID: <347724.c2406735298@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2406735298
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I exaggerated for comedic effect: it just stays frozen forever and I need to manually shut it down.

aha, comedic effect successfull ;-) So my bet is that you've exhausted your memory and swap. Solution is to reduce the number of jobs * cores, so that the memory usage is also reduced.
