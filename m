From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gonic should have read & write access to `podcast-path` and `cache-path`
Date: Thu, 17 Apr 2025 08:26:38 +0000
Message-ID: <399348.c2812164676@nixpkgs.nixlore.dev>
In-Reply-To: <399348@nixpkgs.nixlore.dev>
References: <399348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399348#issuecomment-2812164676
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Podcasts should be writeable since #382049, but it hasn't been backported to 24.11. I'll create a PR to update the cache, I see now that it only works with the default value.
