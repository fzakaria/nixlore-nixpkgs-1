From: "apyrgio" <apyrgio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dangerzone
Date: Mon, 15 Dec 2025 13:27:55 +0000
Message-ID: <343002.c3655654019@nixpkgs.nixlore.dev>
In-Reply-To: <343002@nixpkgs.nixlore.dev>
References: <343002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343002#issuecomment-3655654019
X-GitHub-Login: apyrgio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, I just found out about this issue. Ok, heads up for anyone that wants to package Dangerzone (thanks!) and stumbles on this issue:

We've recently ditched the `image-id` check, and instead we're verifying container images using Sigstore, and an embedded `cosign` binary. Don't know if it's better or worse, but we're happy to collaborate with anyone who wants to package our project in NixOS. We're not well-versed in NixOS, but we can assist NixOS users who want to commit time to that.

Feel free to get in touch in our [issue tracker](https://labyrinth.zone/notice/B1FMKVwHPvqb9nJMKu).
