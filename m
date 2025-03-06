From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angular-language-server: collision with typescript
Date: Thu, 06 Mar 2025 18:18:37 +0000
Message-ID: <387400.c2704610775@nixpkgs.nixlore.dev>
In-Reply-To: <387400@nixpkgs.nixlore.dev>
References: <387400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387400#issuecomment-2704610775
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typescript isn't the kind of thing that goes in your system packages. Look into https://nix.dev/tutorials/first-steps/declarative-shell per project.
