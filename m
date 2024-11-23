From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Sat, 23 Nov 2024 16:08:54 +0000
Message-ID: <355189.c2495525539@nixpkgs.nixlore.dev>
In-Reply-To: <355189@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#issuecomment-2495525539
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Be aware: #122608

Thanks. If I'm honest, that looks quite overengineered and I'm glad I won't be the one maintaining it. Of course, my own PR is rather underengineered, missing tests and documentation, so I shouldn't complain.

Once #122608 is merged and includes documentation on what the input and output of a pipeline node look like, I won't mind porting my algorithm to work in that framework.
