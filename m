From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: fix electron not being able to find libGL
Date: Fri, 02 Feb 2024 19:17:39 +0000
Message-ID: <282595.c1924525747@nixpkgs.nixlore.dev>
In-Reply-To: <282595@nixpkgs.nixlore.dev>
References: <282595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282595#issuecomment-1924525747
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be another instance of #272912

It might be a better idea to fix this directly in electron so it gets fixed for all instances.
