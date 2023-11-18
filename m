From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Keymapp
Date: Sat, 18 Nov 2023 11:11:28 +0000
Message-ID: <266113.c1817478988@nixpkgs.nixlore.dev>
In-Reply-To: <266113@nixpkgs.nixlore.dev>
References: <266113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266113#issuecomment-1817478988
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://www.reddit.com/r/rust/comments/16tzu8w/comment/k3czf51/?utm_source=share&utm_medium=web2x&context=3) helped to resolve it. So it works like this now:
```
__NV_PRIME_RENDER_OFFLOAD=1 keymapp
```

Should I include this patch directly in the derivation or leave it out since it affects only nvidia users?
