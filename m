From: "patwid" <patwid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-java: init at 1.68.1
Date: Sun, 16 Feb 2025 18:07:29 +0000
Message-ID: <355212.c2661551662@nixpkgs.nixlore.dev>
In-Reply-To: <355212@nixpkgs.nixlore.dev>
References: <355212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355212#issuecomment-2661551662
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, it should be possible, to enable automatic updates, simply by adding the following line (as well as adding the corresponding argument to the inputs):

```
passthru.updateScript = nix-update-script { };
```
