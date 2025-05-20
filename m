From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Tue, 20 May 2025 18:36:10 +0000
Message-ID: <384691.rc2098633330@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc2094133724@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc2094133724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2098633330
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/fix-plugin-copy.patch b/pkgs/applications/networking/mumble/fix-plugin-copy.patch

@felixsinger I am sorry, but I seem to lack the knowledge to understand why the output directory for the plugins is set up differently when building in nix than it is in their build server. From observation I can see that it is, but I don't understand (yet) why. Do you have any input on why that might be? Otherwise I would say keep the assumption that it is just a nix thing this is different and try to move on to make it better later?
