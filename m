From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gapcast: init at 1.0.3
Date: Tue, 10 Sep 2024 12:00:00 +0000
Message-ID: <340971.r2292224740@nixpkgs.nixlore.dev>
In-Reply-To: <340971@nixpkgs.nixlore.dev>
References: <340971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340971#pullrequestreview-2292224740
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.  The application might need a wrapper for wayland compatibility (currently just crashes without X.org) but that can be a follow-up PR.

However, you should likely set `meta.platform`, regardless of whether you fix the build on Darwin.
