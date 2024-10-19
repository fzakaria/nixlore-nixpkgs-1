From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.smart-copy-paste-2: init at 0-unstable-2023-11-25
Date: Sat, 19 Oct 2024 15:43:12 +0000
Message-ID: <311388.r2379560041@nixpkgs.nixlore.dev>
In-Reply-To: <311388@nixpkgs.nixlore.dev>
References: <311388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311388#pullrequestreview-2379560041
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I just checked the source code of the script and it depends on xclip / pbclip to work. So those need to be provided.
