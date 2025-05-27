From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add myself to some more packages as maintainer
Date: Tue, 27 May 2025 13:27:28 +0000
Message-ID: <411367.c2912515387@nixpkgs.nixlore.dev>
In-Reply-To: <411367@nixpkgs.nixlore.dev>
References: <411367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411367#issuecomment-2912515387
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think my patches do not alter the state of formatting, do they? I mean,... there are no new "too long" lines here, are there?
> 
> Or must lists in nixpkgs be splitted to multiple lines as soon as they have more than one element (which would explain the failing test).

Try run `nix fmt`. They should run other multiple lines.
