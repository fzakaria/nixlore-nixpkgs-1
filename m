From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: libpq-only lib output
Date: Sat, 09 Dec 2023 18:20:19 +0000
Message-ID: <273175.c1848605786@nixpkgs.nixlore.dev>
In-Reply-To: <273175@nixpkgs.nixlore.dev>
References: <273175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273175#issuecomment-1848605786
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only a draft. Just curious about the initial thoughts on this approach from maintainers who have more experience dealing with postgres. cc @thoughtpolice @marsam

I tested this with a sample project using libpq through `postgresql.lib` and it seems to work fine. But I'm not familiar with the intricacies of the postgres server and all its extensions.
