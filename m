From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsForCross: add a way to create custom cross system package set
Date: Mon, 29 Apr 2024 15:30:11 +0000
Message-ID: <306625.c2083044289@nixpkgs.nixlore.dev>
In-Reply-To: <306625@nixpkgs.nixlore.dev>
References: <306625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306625#issuecomment-2083044289
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to import Nixpkgs twice like in your example. Just import it once for cross, and use `pkgsBuildBuild` for native things.
