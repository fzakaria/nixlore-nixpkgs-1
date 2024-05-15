From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Wed, 15 May 2024 21:35:26 +0000
Message-ID: <297434.c2113493967@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2113493967
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking about it, just adding `security.pam.services.ly.startSession = lib.mkForce false;` would be enough to test this theory.

Just tried it. Unfortunately, it breaks `ly`. When I try to log in, I get a blank screen for a few seconds and then I'm taken back to `ly` with the message "logged out" at the top of the username and password box.
