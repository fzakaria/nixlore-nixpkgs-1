From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-java-client: drop
Date: Sat, 29 Mar 2025 20:35:52 +0000
Message-ID: <391100.c2764233716@nixpkgs.nixlore.dev>
In-Reply-To: <391100@nixpkgs.nixlore.dev>
References: <391100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391100#issuecomment-2764233716
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can probably skip the changelog entry for something that has been `knownVulnerabilities` for many years. The `throw` seems like enough to me.
