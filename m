From: "Jdogzz" <Jdogzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use Blu-ray menus in VLC due to error complaining Java is missing
Date: Mon, 24 Jun 2024 19:57:33 +0000
Message-ID: <321924.c2187302226@nixpkgs.nixlore.dev>
In-Reply-To: <321924@nixpkgs.nixlore.dev>
References: <321924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321924#issuecomment-2187302226
X-GitHub-Login: Jdogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure thing, here are what I believe are the relevant lines:

Java
https://github.com/Jdogzz/nixosconfig/blob/master/configuration/configuration.nix#L89

VLC overlay
https://github.com/Jdogzz/nixosconfig/blob/master/configuration/configuration.nix#L103

VLC install
https://github.com/Jdogzz/nixosconfig/blob/master/configuration/configuration.nix#L125

I'm rebuilding my fleet right now and I'll run a test on a fresh system. If I get failure I'll report back here.
