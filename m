From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pygobject3` doesn't really seem to work
Date: Tue, 10 Sep 2024 16:03:50 +0000
Message-ID: <341038.c2341361840@nixpkgs.nixlore.dev>
In-Reply-To: <341038@nixpkgs.nixlore.dev>
References: <341038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341038#issuecomment-2341361840
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like only `gobject-introspection` was needed to not get an error on that import... but, point still stands. Why isn't it in the derivation's `dependencies` list?
