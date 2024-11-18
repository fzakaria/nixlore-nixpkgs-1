From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Mon, 18 Nov 2024 18:05:36 +0000
Message-ID: <356826.c2483768464@nixpkgs.nixlore.dev>
In-Reply-To: <356826@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#issuecomment-2483768464
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A new fetcher has been introduced and its usage is encouraged: #349360.

the docs say to use that new fetcher only if cargo lock has git dependencies:
> Exception: If the application has cargo git dependencies, the cargoHash approach will not work by default. In this case, you can set useFetchCargoVendor = true to use an improved fetcher that supports handling git dependencies.

but if you say I should use that.. does simply adding `useFetchCargoVendor = true;` do the trick, or do i need to something else? @ambroisie
