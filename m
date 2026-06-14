From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastfetch: reduce hard dependencies
Date: Sun, 14 Jun 2026 17:26:39 +0000
Message-ID: <401717.c4702498526@nixpkgs.nixlore.dev>
In-Reply-To: <401717@nixpkgs.nixlore.dev>
References: <401717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401717#issuecomment-4702498526
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the top-level fastfetch package really need libefl? That adds 1.55 GB of closure size to fastfetch, and not many people use the Enlightenment Window Manager
