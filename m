From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/licenses: add rsal
Date: Tue, 22 Apr 2025 17:59:15 +0000
Message-ID: <400776.c2822077029@nixpkgs.nixlore.dev>
In-Reply-To: <400776@nixpkgs.nixlore.dev>
References: <400776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400776#issuecomment-2822077029
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is very unlikely that anybody other than Redis Inc. would want to use their custom license. Does other software from Redis Inc. use the same license? If this license is only used by the redis package, and only will be for the forseeable future, it probably makes more sense to inline it in that package — it's not really good if licenses.nix fills up with every special single-use commercial license.
