From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Wed, 12 Mar 2025 13:33:12 +0000
Message-ID: <389204.c2717903731@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2717903731
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with exporting this stuff in cargoSetupHook instead of having to use setEnv before every invocation, but every variable in setEnv is there for a reason, and I don't think it's right to just throw them away.

> When I recently digged into this, nobody seemed to be really understanding why this setEnv stuff was needed.

I expect I can explain any of the variables you're not sure of the purpose of.
