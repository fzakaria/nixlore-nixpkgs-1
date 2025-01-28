From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb-ce-8.0.4: Did not find version 8.0.4 in the output of the command
Date: Tue, 28 Jan 2025 16:27:20 +0000
Message-ID: <377016.c2619488708@nixpkgs.nixlore.dev>
In-Reply-To: <377016@nixpkgs.nixlore.dev>
References: <377016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377016#issuecomment-2619488708
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright. Is there a way to track its state without opening up this webpage?

You can manually check if the if the nixos-unstable branch contains commit cb681febb7ee94de8fc198684705ad5bdcfd8a44

Once it does, https://github.com/NixOS/nixpkgs/compare/nixpkgs-unstable...cb681febb7ee94de8fc198684705ad5bdcfd8a44 will be empty
