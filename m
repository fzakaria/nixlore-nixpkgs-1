From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 15:20:29 +0000
Message-ID: <296134.c2040075190@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040075190
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does use them, there are projects in nixpkgs that have non-standard feeds, e.g.: 

That's true, but there may still be issues with authentication or packageSourceMapping.  In the config example above, it will look for `Akka.Persistence.PostgreSql` in all of the sources in order, and use the first one it finds.  That may not always be desired.
