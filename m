From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bap: Error loading z3ml on darwin
Date: Tue, 02 Jan 2024 17:06:01 +0000
Message-ID: <272953.c1874299152@nixpkgs.nixlore.dev>
In-Reply-To: <272953@nixpkgs.nixlore.dev>
References: <272953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272953#issuecomment-1874299152
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I would try my hand at bisecting this today, but I was unable to find a good commit. This suggests either

1. this has *never* worked on darwin, or
2. something about how macOS works has changed, causing the breakage.
