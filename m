From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Mon, 01 Apr 2024 01:35:11 +0000
Message-ID: <297212.c2029008546@nixpkgs.nixlore.dev>
In-Reply-To: <297212@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#issuecomment-2029008546
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only after we add the warning?

Ofborg evals with `allowAliases = false;`, so you would get hard failures if we didnt migrate.... the warning is more for out-of-tree code.
