From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Sun, 09 Feb 2025 06:09:20 +0000
Message-ID: <380312.c2646087465@nixpkgs.nixlore.dev>
In-Reply-To: <380312@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#issuecomment-2646087465
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah is the problem that since we're talking `buildRustPackage` not `buildRustCrate`, we need to apply again and again what is conceptually a single bunch of override for a single library?

In that case, carry on :)
