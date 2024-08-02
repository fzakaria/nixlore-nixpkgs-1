From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.5 -> 0.3.9
Date: Fri, 02 Aug 2024 14:04:06 +0000
Message-ID: <331585.c2265472669@nixpkgs.nixlore.dev>
In-Reply-To: <331585@nixpkgs.nixlore.dev>
References: <331585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331585#issuecomment-2265472669
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I encountered mismatched hashes when using version 0.3.1
> Do you know any solutions :(

I apologize for letting this through; it appears that upstream ollama changed the `v0.3.1` tag (which _is_ bad practice), breaking the build. I'll be more careful in the future.

I've created pull request #331780 to fix it.
