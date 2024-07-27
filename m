From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: remove nose dependency and modernize
Date: Sat, 27 Jul 2024 12:21:06 +0000
Message-ID: <327240.c2254134613@nixpkgs.nixlore.dev>
In-Reply-To: <327240@nixpkgs.nixlore.dev>
References: <327240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327240#issuecomment-2254134613
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this doesn’t build because the `six` and `nose` changes are after the last release, sorry; I assumed the version bump had already happened. You can re‐add it for now.
