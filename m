From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: migrate to a static user
Date: Wed, 27 Nov 2024 00:00:44 +0000
Message-ID: <359163.c2502214543@nixpkgs.nixlore.dev>
In-Reply-To: <359163@nixpkgs.nixlore.dev>
References: <359163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359163#issuecomment-2502214543
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, though likely not everyone who wants to use the module knows about this systemd feature, whereas the `extraGroups = [ "acme" ]` thing is kind of standard. tbh I also dislike the DynamicUser feature because I've found it very hard to restore a backup of the StateDirectory for a service with dynamically allocated uid in a way that makes systemd happy, but this is besides the point.
