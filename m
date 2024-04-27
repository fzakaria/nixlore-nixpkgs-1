From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate some packages to finalAttrs, also reference lib explicitly in meta
Date: Sat, 27 Apr 2024 13:41:51 +0000
Message-ID: <307188.c2080690135@nixpkgs.nixlore.dev>
In-Reply-To: <307188@nixpkgs.nixlore.dev>
References: <307188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307188#issuecomment-2080690135
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa done.
I,
- migrated packages to use `finalAttrs`
- removed `with lib;` and used `lib.` when needed
- did some basic cleanup.
