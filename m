From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: fix build hash, add versionCheckHook
Date: Fri, 14 Mar 2025 15:49:01 +0000
Message-ID: <389854.r2685985635@nixpkgs.nixlore.dev>
In-Reply-To: <389854@nixpkgs.nixlore.dev>
References: <389854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389854#pullrequestreview-2685985635
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not the problem. The `src.hash` wasn't updated in #385875, so 0.6.0 gets build. (also the cargoHash then needs to be updated).

As general note: this commit should have been named `lovely-injector: fix build [... further description]`
