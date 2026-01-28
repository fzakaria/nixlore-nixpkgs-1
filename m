From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Wed, 28 Jan 2026 13:14:59 +0000
Message-ID: <420528.c3811247884@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3811247884
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.5 and 4.6 both pass tests.  

4.3 doesn't compile, and 4.4 fails to run the export tests.  For now I just have them disabled in meta.platforms.  Does anyone feel strongly about supporting these older versions?
