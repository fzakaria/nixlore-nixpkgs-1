From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Thu, 07 May 2026 08:33:19 +0000
Message-ID: <340136.c4395491594@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-4395491594
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's probably worth noting that Nginx has (since this PR was created) introduced an official module for handling ACME within Nginx itself ([link](https://github.com/nginx/nginx-acme)). Because it installs the ALPN-handler at the module level, it doesn't require changes like requiring a stream proxy in front of the https proxy.

I made a PR for this module with tests for TLS ALPN challenge: #433676
