From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Tue, 16 Jul 2024 12:38:21 +0000
Message-ID: <325844.c2230784924@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2230784924
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>considering how slow the build is already

Uh, yes, that’s a bug (see #321847) 😅

With https://github.com/NixOS/nixpkgs/pull/220204#issuecomment-2229544988, it takes ~10m to build instead of >30m. I’ll open a separate PR soon that switches Node.js build to ninja based on the patch attached to the comment.
