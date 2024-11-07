From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: make node-based built-in LSPs work on NixOS
Date: Thu, 07 Nov 2024 07:47:58 +0000
Message-ID: <354063.c2461537559@nixpkgs.nixlore.dev>
In-Reply-To: <354063@nixpkgs.nixlore.dev>
References: <354063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354063#issuecomment-2461537559
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wrote this specifically for use with the "raw" package (no FHS env) and it appears to work well for that.
> 
> The question is that I don't know for sure that this won't cause problems for people who use the "FHS" variant.
> 
> The FHS environment also presumably makes this wrapper unnecessary (since the binaries that Zed downloads from the internet should work in the FHS environment as-is), so I don't know if users of the FHS variant would prefer to leave the nodejs management to Zed or handle it on the nixpkgs side.

Ok this is clear. I am fine with merging this. Thanks for fixing node support :)
