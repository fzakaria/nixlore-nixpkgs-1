From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: 4.4-stable -> 4.4.1-stable
Date: Thu, 10 Apr 2025 11:49:57 +0000
Message-ID: <393441.c2792482831@nixpkgs.nixlore.dev>
In-Reply-To: <393441@nixpkgs.nixlore.dev>
References: <393441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393441#issuecomment-2792482831
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update script seems to be working for the godot-mono package, removing it would be a meaningful regression for godot-mono.

The thing is, it's the same update script for `godot` and `godot-mono`, since the latter is derived from the former.  Either one will update both packages.

Really the only problem I see is that the commit message from the auto updater can be confusing in cases like this.  Perhaps there's already a way to improve how it handles update scripts that aren't 1:1.  I'll have to look into it at some point.
