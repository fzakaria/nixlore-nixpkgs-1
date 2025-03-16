From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix build with webUISupport
Date: Sun, 16 Mar 2025 14:58:52 +0000
Message-ID: <389807.c2727485803@nixpkgs.nixlore.dev>
In-Reply-To: <389807@nixpkgs.nixlore.dev>
References: <389807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389807#issuecomment-2727485803
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, theres #389796, so maybe let's wait with this patch until the update gets through? Also, since it says a lot of packages will need rebuilding, maybe combine it?

We should target staging because of the many rebuilds, as the update PR does as well, and I don't think we should wait since this package is *currently* broken for many people regardless of that update.
