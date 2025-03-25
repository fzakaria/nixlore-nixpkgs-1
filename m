From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Tue, 25 Mar 2025 11:01:01 +0000
Message-ID: <392471.c2750882885@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#issuecomment-2750882885
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a nice PR but I am still unsure about moving the files to "non-generated" or to "utils/". Is it a problem to leave them where they are ? especially if you dont like the name either. 
I find `plugins/vim2nix` more meaningful than `plugins/non-generated/vim2nix`, generated things in nixpkgs are usually called "generated" so they are not by default. 
Wont moving the updater conflict with https://github.com/NixOS/nixpkgs/pull/380691 ?
