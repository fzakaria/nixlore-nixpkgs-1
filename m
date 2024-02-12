From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Mon, 12 Feb 2024 17:58:33 +0000
Message-ID: <286399.c1939251878@nixpkgs.nixlore.dev>
In-Reply-To: <286399@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#issuecomment-1939251878
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems I only copied half the *gitIni* type, the tests should all pass now.

*Edit*: TIL: `git commit -s` adds the signed off line as the last line, so if you have a co-authored by in there too you'll get two of them if you ever have to amend the message (due to a rebase with conflicts for instance).
