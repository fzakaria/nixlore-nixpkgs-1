From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Wed, 02 Apr 2025 20:07:19 +0000
Message-ID: <395559.c2773606876@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2773606876
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `jjui --version` shows `(devel)` instead of the version number. This was already the case in master, but it probably should be fixed. (No idea if this can be easily fixed though, it seems like the problem might be coming from `buildGoModule`?)

Interesting point. I have the same issue with nom, where upstream *doesn't* have it. No idea how to fix that either.
