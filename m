From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Mon, 23 Oct 2023 11:21:57 +0000
Message-ID: <262731.c1774978161@nixpkgs.nixlore.dev>
In-Reply-To: <262731@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#issuecomment-1774978161
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it was explicitly stated that the entire purpose of this PR was to spare people having to read the manpage

You will for sure have to read the manual, just to understand the types of operations---but you don't have to read it *all the time* because the basic syntax (e.g. sets) is convenient and familiar as opposed to random strings. There is no way around reading the manual (and it also shouldn't be our goal to achieve independence of upstream documentation).

> this PR is meant to be an abstraction where the other systemd pieces you mention are not

The other pieces are abstractions as well. They are small wrappers (i.e. structural settings) around the systemd API---the same as what we are proposing here.
