From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env upgrade fails on darwin
Date: Thu, 11 Jan 2024 17:06:06 +0000
Message-ID: <276413.c1887593121@nixpkgs.nixlore.dev>
In-Reply-To: <276413@nixpkgs.nixlore.dev>
References: <276413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276413#issuecomment-1887593121
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker I guess my question is, why didn’t OfBorg fail when this bug was originally introduced? It seems like the issue would have been easy for our CI system to notice—I don’t think you need to build any packages, just evaluate them—but it still got merged into master.
