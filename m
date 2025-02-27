From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.firefox-unwrapped
Date: Thu, 27 Feb 2025 23:18:43 +0000
Message-ID: <385466.c2689327759@nixpkgs.nixlore.dev>
In-Reply-To: <385466@nixpkgs.nixlore.dev>
References: <385466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385466#issuecomment-2689327759
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the first issues (`error: no member named 'moz_xrealloc' in namespace 'std'; did you mean simply 'moz_xrealloc'`) has been resolved via https://phabricator.services.mozilla.com/D239955. I was told to open another issue for the C++ stdlib problem which has been done so and can be found as https://bugzilla.mozilla.org/show_bug.cgi?id=1951000.
