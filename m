From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Tue, 03 Dec 2024 23:34:10 +0000
Message-ID: <358025.c2515804378@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2515804378
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it should be necessary to have a backwards-compatible updater though? Does the updater even get used out-of-tree?

This is what I was mostly worried about.  I've definitely broken people's out-of-tree stuff before with changes to nuget-to-nix, and there have been issues here and there about it.

That being said, I'm sure we could make it result in a clear error with a simple fix (change `nugetDeps` to a .json file).
