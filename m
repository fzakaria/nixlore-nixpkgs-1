From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feluda: init at 1.3.0
Date: Fri, 14 Feb 2025 23:41:43 +0000
Message-ID: <382154.c2660497346@nixpkgs.nixlore.dev>
In-Reply-To: <382154@nixpkgs.nixlore.dev>
References: <382154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382154#issuecomment-2660497346
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@transgirllucy why did you mark this thread as resolved? https://github.com/NixOS/nixpkgs/pull/382154#discussion_r1956791843 . Using your own lock files is discouraged as they are hard to review and consume significant disk space/increase eval times. Please consider using the upstream repo's lock file or add a comment noting why the upstream one will not work if that is the case.
