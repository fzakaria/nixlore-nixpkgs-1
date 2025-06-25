From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: failed to load steamui.so
Date: Wed, 25 Jun 2025 08:14:51 +0000
Message-ID: <388721.c3003812843@nixpkgs.nixlore.dev>
In-Reply-To: <388721@nixpkgs.nixlore.dev>
References: <388721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388721#issuecomment-3003812843
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to test Steam again with kernels 6.12.34, 6.13.12, 6.14.11, and 6.15.3. I used both master (`49b4c51ea9f63df72a4dd8c584e83b89a40e66af`) and unstable (`08f22084e6085d19bcfb4be30d1ca76ecb96fe54`) branches for Steam and kernel packages. As a result, I couldn't reproduce this issue anywhere. 

@julius-boettger, are you still able to reproduce this bug on kernels 6.12-6.15?
