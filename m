From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lldap: rust 1.80 compatibility
Date: Thu, 08 Aug 2024 09:57:00 +0000
Message-ID: <333125.c2275425215@nixpkgs.nixlore.dev>
In-Reply-To: <333125@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125#issuecomment-2275425215
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, updating just the time crate is painless and fixes the issue: https://github.com/lldap/lldap/pull/947
