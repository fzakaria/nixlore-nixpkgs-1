From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: teamspeak_client
Date: Tue, 01 Oct 2024 17:28:58 +0000
Message-ID: <344885.c2386573196@nixpkgs.nixlore.dev>
In-Reply-To: <344885@nixpkgs.nixlore.dev>
References: <344885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344885#issuecomment-2386573196
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, until this is fixed in nixpkgs:

The file is still available at the Internet Archive. You can fetch it from there and write it into the store, with something like this:

```
nix-prefetch-url https://web.archive.org/web/20180925102005/http://dl.4players.de/ts/client/pluginsdk/pluginsdk_3.1.1.1.zip
```
