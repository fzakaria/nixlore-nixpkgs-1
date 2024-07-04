From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] binutils: fix build on Darwin
Date: Thu, 04 Jul 2024 20:50:30 +0000
Message-ID: <324613.c2209551135@nixpkgs.nixlore.dev>
In-Reply-To: <324613@nixpkgs.nixlore.dev>
References: <324613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324613#issuecomment-2209551135
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though the patch wasn’t originally conditional, I’m making it conditional on Darwin to avoid Linux rebuilds.
