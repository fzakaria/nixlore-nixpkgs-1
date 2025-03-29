From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.thelounge-*: drop
Date: Sat, 29 Mar 2025 03:07:26 +0000
Message-ID: <389425.c2763048908@nixpkgs.nixlore.dev>
In-Reply-To: <389425@nixpkgs.nixlore.dev>
References: <389425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389425#issuecomment-2763048908
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my part, it is... very annoying that I suddenly need to repackage several themes because they were suddenly all dropped at once with no packaged replacements. With this being the case, you may want to remove `theLoungePlugins` as it now refers to nonexistent packages.
