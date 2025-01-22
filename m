From: "krostar" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nats: configuration verification breaks when using a resolver
Date: Wed, 22 Jan 2025 16:13:56 +0000
Message-ID: <333119.c2607669716@nixpkgs.nixlore.dev>
In-Reply-To: <333119@nixpkgs.nixlore.dev>
References: <333119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333119#issuecomment-2607669716
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sharing the same issue, I've shared it in the same thread as yours : https://github.com/NixOS/nixpkgs/pull/322035#issuecomment-2607665883

The configuration validation should not happen during build time, but once the service is started.
