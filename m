From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libliftoff: fix `override` mechanism by using `callPackage`
Date: Sat, 29 Jun 2024 17:16:44 +0000
Message-ID: <323404.c2198266427@nixpkgs.nixlore.dev>
In-Reply-To: <323404@nixpkgs.nixlore.dev>
References: <323404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323404#issuecomment-2198266427
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex I think it's fine to use callPackage here as the nested `callPackage`s bring in their own `.override`s and thereby simply overwrite the previous one.
