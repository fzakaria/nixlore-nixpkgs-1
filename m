From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yewtube: runtime failure
Date: Thu, 08 Aug 2024 16:44:20 +0000
Message-ID: <326862.c2276248045@nixpkgs.nixlore.dev>
In-Reply-To: <326862@nixpkgs.nixlore.dev>
References: <326862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326862#issuecomment-2276248045
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case I surmise they're not using yt-dlp at all, and trying to roll their own extraction mechanism, in which case we'd eventually have to drop the package.
