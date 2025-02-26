From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Wed, 26 Feb 2025 20:03:39 +0000
Message-ID: <385356.c2686070699@nixpkgs.nixlore.dev>
In-Reply-To: <385356@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#issuecomment-2686070699
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~When building and running this locally I see the following error:~~

```sh
./result/bin/vpn-slice
No module named 'distutils'
```

~~Is there more that needs to be done in order to make vpn-slice work with setuptools instead of distutils?~~

Please disregard my comment above, my test-setup was erroneous.
