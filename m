From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ryujinx hangs intermittently during testing
Date: Fri, 23 Aug 2024 01:04:28 +0000
Message-ID: <325857.c2305990633@nixpkgs.nixlore.dev>
In-Reply-To: <325857@nixpkgs.nixlore.dev>
References: <325857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325857#issuecomment-2305990633
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far I haven't seen this when building with nix-build -A ryujinx, but it seems to happen most times I build with nixpkgs-review which uses nix build.

Has anyone seen anything that contradicts this?  Maybe we could try piping the output to temporary files.

I'm not against disabling checks, but I have a suspicion that this is a problem with the `dotnet test` infrastructure, and may pop up elsewhere.

edit: I just had a successful build with `nix build`, so I guess what I'm wondering is if anyone has seen the hang outside of `nixpkgs-review`.  I realise it might be intermittent, but I can't remember the last time I had a build under nixpkgs-review that didn't hang.
