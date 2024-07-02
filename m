From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Tue, 02 Jul 2024 22:59:52 +0000
Message-ID: <321015.c2204635048@nixpkgs.nixlore.dev>
In-Reply-To: <321015@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#issuecomment-2204635048
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just started testing out the module. I forgot that bwrap doesn't like capabilities. https://github.com/NixOS/nixpkgs/pull/309906 will need to be merged first.
