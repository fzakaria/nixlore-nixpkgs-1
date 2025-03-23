From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gen-nvim: init at 2024-05-03
Date: Sun, 23 Mar 2025 22:06:20 +0000
Message-ID: <309123.c2746492754@nixpkgs.nixlore.dev>
In-Reply-To: <309123@nixpkgs.nixlore.dev>
References: <309123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309123#issuecomment-2746492754
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Whether it's patched into the source or added as a runtime dep, `ollama` should be added alongside `curl`. See:
> > https://github.com/David-Kunz/gen.nvim/blob/c9a73d8c0d462333da6d2191806ff98f2884d706/lua/gen/init.lua#L52
> 
> It was brought up on Matrix that `ollama` is a pretty hefty package and users may want to bring their own variant (e.g. the CUDA variant, or a non-Nix version). This plugin allows configuring the commands, so actual use isn't an issue, but you wouldn't be able to avoid a closure size increase. Maybe we don't want to add `ollama` to the `runtimeDeps`? Or maybe there's some way to configure which (if any) version of `ollama` should be added to `runtimeDeps`? I know this is possible with "normal" packages but I don't know how easy it is with vim plugins.

I agree, we should let user the possibility and responsibility to provide `ollama`.
