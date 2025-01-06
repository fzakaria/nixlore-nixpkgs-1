From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fetch-nupkg SkiaSharp.NativeAssets.Linux 3.0.0-preview.4.1
Date: Mon, 06 Jan 2025 13:56:13 +0000
Message-ID: <370827.c2573163426@nixpkgs.nixlore.dev>
In-Reply-To: <370827@nixpkgs.nixlore.dev>
References: <370827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370827#issuecomment-2573163426
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also manually call `autoPatchelf` instead of letting the hook try to patchelf everything.

That would probably work, but I'm not sure if we should keep incompatible libs around in the package.  We do more general patching of all ELFs outside of overrides.
