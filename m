From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] release: forbid use of `lib.fileset` in Nixpkgs
Date: Wed, 08 Apr 2026 16:48:40 +0000
Message-ID: <369694.c4207932555@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694#issuecomment-4207932555
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They can use file sets, but that does not help the fact that filesets rely on underspecified behaviours in Nix?

On 8 April 2026 16:42:45 UTC, Emily ***@***.***> wrote:
>emilazy left a comment (NixOS/nixpkgs#369694)
>
>The Nixpkgs manual is targeted at users of Nixpkgs, who can use filesets. But documenting the current state for use within Nixpkgs in our contributing documentation makes sense, yeah.
>
