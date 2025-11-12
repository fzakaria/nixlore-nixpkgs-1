From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Wed, 12 Nov 2025 23:07:19 +0000
Message-ID: <340136.c3524264902@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-3524264902
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably worth noting that Nginx has (since this PR was created) introduced an official module for handling ACME within Nginx itself ([link](https://github.com/nginx/nginx-acme)). Because it installs the ALPN-handler at the module level, it doesn't require changes like requiring a stream proxy in front of the https proxy.
