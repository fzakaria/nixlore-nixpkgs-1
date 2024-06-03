From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bCacheFS as root that worked (and continues to work) on 23.11 fails on 24.05
Date: Mon, 03 Jun 2024 05:52:42 +0000
Message-ID: <316396.c2144333004@nixpkgs.nixlore.dev>
In-Reply-To: <316396@nixpkgs.nixlore.dev>
References: <316396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316396#issuecomment-2144333004
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did *not* like that.
 
More details once I can extract them... If I can

Edit: okay so that crash happened before it was able to write a boot log to disk. Gunna have to resort to screen pictures. FWIW It looked like a list of files, and then it told me the root account was locked.
