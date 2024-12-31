From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Tue, 31 Dec 2024 04:58:30 +0000
Message-ID: <369415.c2566132790@nixpkgs.nixlore.dev>
In-Reply-To: <369415@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#issuecomment-2566132790
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I suggest it. Adding a test that includes all packaged plugins in the dprint.json enhances the stability of the dprint package in combination with dprint-plugins.

Or would injecting the dprint CLI package for each plugin package's `checkPhase` be more fluent?
