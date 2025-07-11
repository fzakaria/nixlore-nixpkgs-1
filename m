From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: specify that mebibytes are used when it's ambiguous
Date: Fri, 11 Jul 2025 19:31:39 +0000
Message-ID: <424169.c3063529645@nixpkgs.nixlore.dev>
In-Reply-To: <424169@nixpkgs.nixlore.dev>
References: <424169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424169#issuecomment-3063529645
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we end up thinking that the spelled out "1024 × 1024 bytes" is too much, can always merge another PR to undo it.

I like it, personally, because it's way too easy to scan "megabytes" and "mebibytes" as the same thing. The extra detail puts a visual speed bump on that misreading.
