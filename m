From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest-django: tests fail due to sandbox on aarch64-darwin
Date: Fri, 26 Jan 2024 20:50:58 +0000
Message-ID: <284099.c1912679627@nixpkgs.nixlore.dev>
In-Reply-To: <284099@nixpkgs.nixlore.dev>
References: <284099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284099#issuecomment-1912679627
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.nixos.org/t/dealing-with-tests-that-require-networking-support/13804

In a case like this, would disabling these tests be appropriate?

They seem to only need access to `localhost` -- is that permissible in a sandboxed build?
