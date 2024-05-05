From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: mark broken
Date: Sun, 05 May 2024 14:32:31 +0000
Message-ID: <299645.c2094832698@nixpkgs.nixlore.dev>
In-Reply-To: <299645@nixpkgs.nixlore.dev>
References: <299645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299645#issuecomment-2094832698
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a broad issue in Nixpkgs - that we lack a robust way to describe why packages are broken, besides writing a comment above the `broken = true;` line. I suggest to not insist on inventing a solution to this issue here, and skip to the common approach of simply `broken = true;` along with a comment.
