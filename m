From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahk_x11: init at 1.0.4
Date: Fri, 26 Apr 2024 06:35:34 +0000
Message-ID: <298173.c2078722353@nixpkgs.nixlore.dev>
In-Reply-To: <298173@nixpkgs.nixlore.dev>
References: <298173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298173#issuecomment-2078722353
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new push just now utilized the `copyShardDeps` flag introduced in #289266 (merged days ago).

#305484 may change the situation a bit, too, because this package is using gi-crystal. In https://github.com/NixOS/nixpkgs/pull/305484#issuecomment-2067747412, I was hoping we can have a better way of packaging Crystal packages that use gi-crystal.

CC @sund3RRR.
