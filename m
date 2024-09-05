From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 20:44:41 +0000
Message-ID: <331150.c2332598995@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332598995
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a big departure though, because of this insanity: https://learn.microsoft.com/en-us/nuget/concepts/dependency-resolution#lowest-applicable-version

If Avalonia uses semver, we *should* be safe to have only one package per major version. However maybe we can have one package per major and minor if you'd like to reduce the risks.

> Also, this is a bit off topic, but I recently discovered this:
> 
> [AvaloniaUI/Avalonia#16878](https://github.com/AvaloniaUI/Avalonia/discussions/16878)
> 
> It's trivial to work-around with a source-built avalonia.

Yeah, this is a bit shady and we should definitely not include it in our source-build. I'm unsure if it warrants a block in `nuget-to-nix` though.
