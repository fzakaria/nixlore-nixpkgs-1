From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGraalvm: fix build in x86_64-darwin
Date: Tue, 26 Mar 2024 15:01:08 +0000
Message-ID: <299203.c2020673134@nixpkgs.nixlore.dev>
In-Reply-To: <299203@nixpkgs.nixlore.dev>
References: <299203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299203#issuecomment-2020673134
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working now:

@ofborg build babashka clojure-lsp

CC @deejayem for review.
