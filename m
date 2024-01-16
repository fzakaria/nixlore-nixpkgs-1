From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Tue, 16 Jan 2024 00:41:02 +0000
Message-ID: <273665.c1892913612@nixpkgs.nixlore.dev>
In-Reply-To: <273665@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#issuecomment-1892913612
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fell out of this for a bit... what's the state of this PR? Should look into merging this or into closing this?

Sorry for the delay - I've been meaning to make changes based on your feedback, but haven't found the time. If #279927 adds the Python support and non-cudatoolkit-ness implemented here I'm happy to close it. Otherwise I can hopefully finish it sometime this week.

My main concern re `cudatookit` is Jetson support - I can confirm this PR as it is works on a Jetson Orin NX.
