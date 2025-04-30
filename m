From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stunnel: No way to specify SNI configurations for servers
Date: Wed, 30 Apr 2025 19:03:22 +0000
Message-ID: <397835.c2843004180@nixpkgs.nixlore.dev>
In-Reply-To: <397835@nixpkgs.nixlore.dev>
References: <397835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397835#issuecomment-2843004180
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround; explicitly setting `accept` to `null` in the service entry will do the Right Thing for SNI.
