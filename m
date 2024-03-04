From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Mon, 04 Mar 2024 22:17:16 +0000
Message-ID: <278108.r1915459162@nixpkgs.nixlore.dev>
In-Reply-To: <278108@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#pullrequestreview-1915459162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can append `"${placeholder "out"}/lib/lunacy"` to `appendRunpaths` and then remove the makeWrapper. Technically, this could be in `runtimeDependencies` but all items in that array get an extra `lib` appended so will not work.
