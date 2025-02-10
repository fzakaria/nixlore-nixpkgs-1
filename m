From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/php: use buildComposerProject2
Date: Mon, 10 Feb 2025 21:37:24 +0000
Message-ID: <380989.r2607230327@nixpkgs.nixlore.dev>
In-Reply-To: <380989@nixpkgs.nixlore.dev>
References: <380989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380989#pullrequestreview-2607230327
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we wait a bit? First deprecate v1? then make the switch transparently so that when calling `buildComposerProject` it points to `buildComposerProject2` instead of the old version.
