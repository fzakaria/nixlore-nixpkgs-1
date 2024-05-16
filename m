From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.languagePacks option is broken
Date: Thu, 16 May 2024 04:54:57 +0000
Message-ID: <312098.c2114026441@nixpkgs.nixlore.dev>
In-Reply-To: <312098@nixpkgs.nixlore.dev>
References: <312098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312098#issuecomment-2114026441
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by "many more instances"? I only see one: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20builtins.nameValuePair%20&type=code

It was broken in #304773

The fix would be to correct this one instance
