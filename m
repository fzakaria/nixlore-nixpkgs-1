From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 20:04:52 +0000
Message-ID: <331150.c2332538218@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332538218
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to include the patches from that PR, or would we need to package avalonia (#336824) to be able to patch it?

If we use the source-built Avalonia from #336824 we could add this PR as a patch, otherwise there's no way to solve this without removing `--no-build`.

> I assume this won't help us until nexusmods-app bumps to an avalonia version that includes [AvaloniaUI/Avalonia#16835](https://github.com/AvaloniaUI/Avalonia/pull/16835), and we'll still have to disable `--no-build` in the meantime?

Unless if we patch the 11.0.x version that nexusmods-app uses yeah, we'll still need to remove the `--no-build`.
