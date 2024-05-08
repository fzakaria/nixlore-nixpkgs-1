From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xml-security-c: fix build on darwin, format, small clean up
Date: Wed, 08 May 2024 15:27:33 +0000
Message-ID: <310099.c2100843871@nixpkgs.nixlore.dev>
In-Reply-To: <310099@nixpkgs.nixlore.dev>
References: <310099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310099#issuecomment-2100843871
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310099` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- opensaml-cpp
- shibboleth-sp

  2 packages built:

- xml-security-c
- xml-tooling-c
