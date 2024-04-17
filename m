From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodi: make overrideAttrs and withPackages composable
Date: Wed, 17 Apr 2024 17:33:18 +0000
Message-ID: <304097.c2061843924@nixpkgs.nixlore.dev>
In-Reply-To: <304097@nixpkgs.nixlore.dev>
References: <304097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304097#issuecomment-2061843924
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though this has nothing to do with this PR, it now rather unfortunately weakly depends on #304845, because `apache-commons-text` suddenly is no longer at the source url and ofborg's compilation checks fail.
