From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-multiple-choice: add missing runtime dependencies
Date: Tue, 11 Feb 2025 09:08:56 +0000
Message-ID: <380878.r2608088711@nixpkgs.nixlore.dev>
In-Reply-To: <380878@nixpkgs.nixlore.dev>
References: <380878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380878#pullrequestreview-2608088711
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, except the PATH thing I'm not sure about.  (see comment)

Also, could you add `graphicsmagick-imagemagick-compat` to the list of dependencies, so we can close #288249 in the same commit?

Thanks!
