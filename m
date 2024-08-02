From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: allow dependencies on other VSCode extensions
Date: Fri, 02 Aug 2024 14:31:40 +0000
Message-ID: <331738.c2265530542@nixpkgs.nixlore.dev>
In-Reply-To: <331738@nixpkgs.nixlore.dev>
References: <331738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331738#issuecomment-2265530542
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extension packages can already include any other Nix dependencies.

So what you want is to have an option for automatically adding 'other extensions'? This might make sense.

Home-Manager is another repository/project. So, here we are thinking in nixpkgs terms. Basically what an extension package ought to be.

Implementation-wise we need to understand how this 'multiple extensions' is going work. Each extension right now is a discrete package. How do you plan implementing this?
