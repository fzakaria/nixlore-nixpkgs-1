From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pulumi-resource-aws v6.28.1 (unstable)
Date: Wed, 03 Apr 2024 07:06:53 +0000
Message-ID: <300994.c2033716924@nixpkgs.nixlore.dev>
In-Reply-To: <300994@nixpkgs.nixlore.dev>
References: <300994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300994#issuecomment-2033716924
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An interesting thing:
If I disconnect from my VPN, I'll get result like yours:
```bash
❯ nix-prefetch-url https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz
path is '/nix/store/5cvlrp9435p04ml8nqxzb3h2pn1vpfnr-pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz'
1ysm8sgjx74xlmsnbi8ygvncjy0vlqi8mj7z5h1pcpxln9xd5jv1
```

However, my VPN works on router level, not on NetworkManager
