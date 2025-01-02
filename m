From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 02 Jan 2025 01:25:57 +0000
Message-ID: <369777.c2567212584@nixpkgs.nixlore.dev>
In-Reply-To: <369777@nixpkgs.nixlore.dev>
References: <369777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369777#issuecomment-2567212584
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I don’t think it’s GCC 14, as GCC 13 also fails. 19.2.0 built before the latest `staging-next`. I’m kinda stumped as to what it could be as it doesn’t look like something involving a third‐party dependency. Bisecting it is hard.
