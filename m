From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterfox: init at 119.0
Date: Sat, 20 Jan 2024 07:09:43 +0000
Message-ID: <268357.c1901827489@nixpkgs.nixlore.dev>
In-Reply-To: <268357@nixpkgs.nixlore.dev>
References: <268357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268357#issuecomment-1901827489
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The closes option i can find is [`programs.firefox.profiles.<name>.extraConfig`](https://nix-community.github.io/home-manager/options.xhtml#opt-programs.firefox.profiles._name_.extraConfig) in home-manager, but it only accepts values known at eval-time.

I used `builtins.readFile` to pass value of user.js into extraConfig. There are however a few problems using it that way, and may require a different option added to hm. Maybe NUR be a better place for this package then.
