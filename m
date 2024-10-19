From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference to `elixir` is not substitued in `elixir-ls` launch script
Date: Sat, 19 Oct 2024 22:19:16 +0000
Message-ID: <349446.c2424245443@nixpkgs.nixlore.dev>
In-Reply-To: <349446@nixpkgs.nixlore.dev>
References: <349446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349446#issuecomment-2424245443
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think youve correctly identified the problem. Would you be willing to test your fix and submut a PR ? We would be happy to help get it merged

I am happy to send a PR if I get some guidance on how implement this in a Nix-idiomatic way! (I am still a Nix beginner).

I looked at the other substitutions and they all check for entire paths which doesn't work here I think and the word "elixir" occurs in other places in the script too!

Are there more sophisticated "patching tools" we can use?
