From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: unpin protobuf_21 where possible
Date: Sun, 15 Sep 2024 09:34:54 +0000
Message-ID: <339631.c2351494924@nixpkgs.nixlore.dev>
In-Reply-To: <339631@nixpkgs.nixlore.dev>
References: <339631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339631#issuecomment-2351494924
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just dropped the python3Packages.onnx change from this PR, so it doesn't have to hold the rest back.  It seems like it will be some time before it can be fixed on staging, due to https://github.com/NixOS/nixpkgs/pull/340252#issuecomment-2350966347.
