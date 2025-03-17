From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: add `autoPatchElfHook` for venmic module
Date: Mon, 17 Mar 2025 16:30:51 +0000
Message-ID: <388827.c2730151094@nixpkgs.nixlore.dev>
In-Reply-To: <388827@nixpkgs.nixlore.dev>
References: <388827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388827#issuecomment-2730151094
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I took a look, and `autoPatchelfHook` is managing to patch the binary for `venmic` correctly, but it's not put in the correct place. I see the actual `venmic` binaries for each platform in `share/lib/legcord/resources/app.asar.unpacked/node_modules/@vencord/venmic/prebuilds`, but they aren't copied by the `pnpm build` step for `electron-builder` for whatever reason.
> 
> I applied this patch to this PR, and I believe `venmic` can work with this, with no extra derivation needed.


Seems to work in my limited testing, converting to a non-draft PR so tests can run.
