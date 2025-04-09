From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] yaziPlugins: init
Date: Wed, 09 Apr 2025 23:43:33 +0000
Message-ID: <396196.c2791205353@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196#issuecomment-2791205353
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, tested update script with a `yazi-rs` plugin and one outside repo. Also tested with and without `@since` in the file. Made script assume no `@since` directive means that it is compatible and will need manual verification.
