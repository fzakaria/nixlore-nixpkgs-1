From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Sun, 02 Mar 2025 19:41:16 +0000
Message-ID: <371232.c2692874609@nixpkgs.nixlore.dev>
In-Reply-To: <371232@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232#issuecomment-2692874609
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage those packages are unrelated, so i'm not sure why they're breaking. issue might be on your end. i've rebased and pushed again in case that helps.
> 
> at the very least, you could share the build logs? otherwise, there is nothing i can do here.

This is weird indeed. `diffoscope` seems to be building on `master`.
`apkleaks` does not even evaluate as `frida` is currently marked as broken there.
