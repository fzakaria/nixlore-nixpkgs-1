From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_8.vmr.x86_64-darwin
Date: Mon, 24 Nov 2025 18:34:07 +0000
Message-ID: <294088.c3572184234@nixpkgs.nixlore.dev>
In-Reply-To: <294088@nixpkgs.nixlore.dev>
References: <294088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294088#issuecomment-3572184234
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to make progress on this we might need someone who can attach a debugger when it hangs.  I only have non-root access to the nix-community builder, and I don't think there's a way to get gdb working without root.

https://github.com/dotnet/runtime/issues/76356 sounds similar, and was closed without resolution.

https://github.com/dotnet/runtime/issues/111628 is where I posted my investigation so far.
