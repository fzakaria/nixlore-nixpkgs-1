From: "erri120" <erri120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Mon, 06 May 2024 08:27:08 +0000
Message-ID: <270372.c2095444561@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2095444561
X-GitHub-Login: erri120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some interesting stuff going on here. You don't have to do hacky workarounds to get this to work. As an example, we can add an option to disable the runtime generation of desktop entry files and provide a template to be used instead. We can also add a build option that disables copying the 7zz executable to the output directory. These things are trivial to implement, feel free to open an issue on the repo and I can take a look.
