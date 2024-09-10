From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: unpin protobuf_21 where possible
Date: Tue, 10 Sep 2024 20:06:47 +0000
Message-ID: <339631.c2341917642@nixpkgs.nixlore.dev>
In-Reply-To: <339631@nixpkgs.nixlore.dev>
References: <339631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339631#issuecomment-2341917642
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like python3Packages.onnx is broken on staging by the protobuf upgrade anyway, so I'll fix it there first and then we can come back to this.
