From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender 4.3.2 crashes under certain conditions
Date: Wed, 22 Jan 2025 11:11:10 +0000
Message-ID: <369850.c2606952555@nixpkgs.nixlore.dev>
In-Reply-To: <369850@nixpkgs.nixlore.dev>
References: <369850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369850#issuecomment-2606952555
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a build issue, not a runtime crash, so is unrelated. It is because nixpkgs’ blender does not build successfully on Darwin (macOS). This is already known (that’s why it’s “marked as broken”, as the error indicates), so it just needs someone willing to fix it.
