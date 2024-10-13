From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/meta: add platform constraints algebra
Date: Sun, 13 Oct 2024 12:45:26 +0000
Message-ID: <348238.c2408966122@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238#issuecomment-2408966122
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I have also realised that their approach trades off the ability to insert arbitrary custom constraints too as all constraints must be wrapped inside of a function that takes the platform as a parameter.

This is an admittedly fringe case and could be remedied using a simple helper function around the custom constraint that applies the same wrapping.
