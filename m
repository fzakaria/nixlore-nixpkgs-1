From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/meta: add platform constraints algebra (adisbladis alternative)
Date: Fri, 15 Nov 2024 03:06:31 +0000
Message-ID: <348281.c2477862863@nixpkgs.nixlore.dev>
In-Reply-To: <348281@nixpkgs.nixlore.dev>
References: <348281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348281#issuecomment-2477862863
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking more about this: I think my approach is the wrong approach, and that https://github.com/NixOS/nixpkgs/pull/348238 just needs to be slightly optimised.

Static introspectability is too important, and the overhead of one attrset per logical condition (AND, OR, NOT, etc) and a few lookups is OK I think.

See https://github.com/Atemu/nixpkgs/pull/2
