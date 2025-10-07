From: "mjschwenne" <mjschwenne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vl-convert-python
Date: Tue, 07 Oct 2025 21:48:43 +0000
Message-ID: <422253.c3378824699@nixpkgs.nixlore.dev>
In-Reply-To: <422253@nixpkgs.nixlore.dev>
References: <422253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422253#issuecomment-3378824699
X-GitHub-Login: mjschwenne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would seem that whatever was causing this as been resolved, and the hydra builds are now succeeding starting from August 25th. In my case, I just needed to update the commit nixpkgs was looking at. 

I'm not sure if this issue should be closed, but just wanted to share this in case anybody else finds this issue.
