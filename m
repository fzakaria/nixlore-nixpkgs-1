From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 00:35:08 +0000
Message-ID: <335110.c2295043205@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295043205
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also see that it breaks ofBorg eval.

https://gist.githubusercontent.com/GrahamcOfBorg/3aec07891449c7d3d62181cfae4b21ff/raw/522dadac8ff8658e329384e5f04f0824f677accc/Output%2520path%2520comparison

That might mean that _effectively_ this is an error, at least within nixpkgs.
