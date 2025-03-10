From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] art: 1.24.2 -> 1.25.3.1
Date: Mon, 10 Mar 2025 14:00:37 +0000
Message-ID: <388366.c2710708388@nixpkgs.nixlore.dev>
In-Reply-To: <388366@nixpkgs.nixlore.dev>
References: <388366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388366#issuecomment-2710708388
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I make an option like programs.art.enableImageFormatPlugins or should I just have a boolean you can set on the package (or both?)

You would certainly need the boolean argument on the package to implement such an option.
