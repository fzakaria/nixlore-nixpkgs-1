From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] release: forbid use of `lib.fileset` in Nixpkgs
Date: Tue, 31 Dec 2024 15:48:26 +0000
Message-ID: <369694.c2566549457@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694#issuecomment-2566549457
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to hear from you or @infinisil about the impact on `lib.fileset` for out-of-tree users. Based on the comment above, I think it'll be rare to run into this issue, since invoking Nix with `-f '<nixpkgs>'` isn't that common in workflows I've seen (most of which use flakes.)

This is the tracking issue where `lib.fileset` work happens, btw:

- https://github.com/NixOS/nixpkgs/issues/266356
