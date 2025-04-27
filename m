From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: remove unused pcre dependency
Date: Sun, 27 Apr 2025 17:18:36 +0000
Message-ID: <402321.r2797697908@nixpkgs.nixlore.dev>
In-Reply-To: <402321@nixpkgs.nixlore.dev>
References: <402321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402321#pullrequestreview-2797697908
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Went through upstream with `git log -i -p -S pcre` and, except for the aforementioned license, no results. Builds fine without pcre and build output doesn't show anything mentioning pcre.

Reviewed-by: patka-123 <patka-123@users.noreply.github.com>
