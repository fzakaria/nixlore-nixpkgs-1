From: "Carl-Llewellyn" <Carl-Llewellyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus opens twice when opened from Firefox
Date: Sun, 24 May 2026 03:16:40 +0000
Message-ID: <409003.c4527253794@nixpkgs.nixlore.dev>
In-Reply-To: <409003@nixpkgs.nixlore.dev>
References: <409003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409003#issuecomment-4527253794
X-GitHub-Login: Carl-Llewellyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A hack relying on changing the timeouts is really nothing more than a temporary crutch. The speeds and the concurrency of the machines vary a lot, so we shouldn't rely on timeouts, at least not by default. Instead, the logic of opening a directory from Firefox has to be rewritten from scratch.

The variation you're talking about is why it's an issue. 

The reason it hasn't been fixed is because it's a nautilus issue, from what I can remember when I was looking at it a long time ago. 

E.g. there's no issue if you change your file manager to dolphin, etc.
