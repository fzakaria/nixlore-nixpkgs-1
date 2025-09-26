From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobase: init at 7.7.0
Date: Fri, 26 Sep 2025 15:16:14 +0000
Message-ID: <403638.c3339125475@nixpkgs.nixlore.dev>
In-Reply-To: <403638@nixpkgs.nixlore.dev>
References: <403638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403638#issuecomment-3339125475
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I genuinely don't understand the value of this package. This isn't anything executable and we only do `buildNpm*` for packages, so this has ZERO value.

I really hope there's a good explanation, because otherwise I'll drop it over in #379542 because it has a sodium-native.node in its closure that wrongly requires an executable stack and I'm not going to patch behind questionable stuff like this.
