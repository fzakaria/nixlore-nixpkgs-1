From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Sun, 23 Mar 2025 09:53:08 +0000
Message-ID: <386864.c2746120947@nixpkgs.nixlore.dev>
In-Reply-To: <386864@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#issuecomment-2746120947
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest solution for fast updates is adding an `updateScript`, so r-ryantm will automatically update. Then you can merge the update with the merge bot, if you are listed in `meta.maintainers`.
Of course it would also be good if `meta.maintainers` contains only active maintainers.
