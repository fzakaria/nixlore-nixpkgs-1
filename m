From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sat, 24 Feb 2024 09:01:58 +0000
Message-ID: <275701.c1962304246@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1962304246
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we just need to decide on how to make prefix resolution work on Darwin.

I fleshed out the patch given above a little in this commit: https://github.com/3541/nixpkgs/commit/c096716234c7d83c006045ca1eb92456440d250c, which is one option.

Alternatively we could keep exploring the launcher-related behavior, although I am skeptical of that working.
