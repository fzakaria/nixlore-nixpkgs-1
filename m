From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Yuzu: create multiplayer service module
Date: Wed, 28 Feb 2024 18:11:16 +0000
Message-ID: <280731.c1969562395@nixpkgs.nixlore.dev>
In-Reply-To: <280731@nixpkgs.nixlore.dev>
References: <280731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280731#issuecomment-1969562395
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can just limit the file injection to the things that you'd realistically want to be secret (which is really just the password?). Then most of the command line can just be built in Nix.
