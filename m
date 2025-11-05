From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fileset: support fileFilter for file sets
Date: Wed, 05 Nov 2025 12:02:09 +0000
Message-ID: <411409.c3490826105@nixpkgs.nixlore.dev>
In-Reply-To: <411409@nixpkgs.nixlore.dev>
References: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409#issuecomment-3490826105
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the "virtual files" part of this and reduced it to only support `fileFilter` for file sets. I think this is a useful addition to have and there should not be conceptual blockers.
