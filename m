From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dwl` fails to build in custom flake
Date: Wed, 04 Sep 2024 12:40:33 +0000
Message-ID: <339520.c2328887190@nixpkgs.nixlore.dev>
In-Reply-To: <339520@nixpkgs.nixlore.dev>
References: <339520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339520#issuecomment-2328887190
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the nature of how `dwl` is configured, I suppose reproducibility is dependent on how each user uses it.

What I was curious about, was the lines in the output.

> dwl>    `pkg-config --variable=pkgdatadir wayland-protocols`/staging/cursor-shape/cursor-shape-v1.xml cursor-shape-v1-protocol.h
dwl> usage: wayland-scanner [OPTION] [client-header|server-header|private-code|public-code] [input_file output_file]

I haven't modified protocols in my Flake, which is why I opened an issue. However, the fact `wayland-scanner` is outputting help, suggests to me there's a problem with the arguments passed.
