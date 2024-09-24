From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Tue, 24 Sep 2024 19:30:08 +0000
Message-ID: <339384.c2372191133@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2372191133
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  you have to use NixOS's environment.systemPackages

This is probably an undesirable result, forcing people to use `systemPackages` now. Is there some other way to add a configuration flag in the polkit package to allow people to manually enable to action there?
