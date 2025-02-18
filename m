From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimix-cursors/vimix-cursor-theme: duplicate package
Date: Tue, 18 Feb 2025 13:13:52 +0000
Message-ID: <383028.c2665683740@nixpkgs.nixlore.dev>
In-Reply-To: <383028@nixpkgs.nixlore.dev>
References: <383028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383028#issuecomment-2665683740
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like both PRs were merged very close together (~1 week apart).

I'd be inclined to keep the version I packaged, as it actually builds the cursors from source, and is slightly more up-to-date (though I'm not sure if the cursors themselves have changed between the tagged release and the last commit).
