From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier (using markdown lists)
Date: Tue, 03 Jun 2025 07:11:53 +0000
Message-ID: <406256.rc2122929490@nixpkgs.nixlore.dev>
In-Reply-To: <406256.rc2122790235@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev> <406256.rc2122790235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256#discussion_r2122929490
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md

I am not aware of something that can enforce that very specific rule in Prettier. However, Prettier is pretty good at wrapping long lines to a maximum amount of characters. This is not enabled in this PR, but I regularly use that feature it in my personal projects.
