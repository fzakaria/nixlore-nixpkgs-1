From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.k3b: add dynamically loaded dependencies
Date: Fri, 29 Mar 2024 02:59:23 +0000
Message-ID: <299695.c2026530595@nixpkgs.nixlore.dev>
In-Reply-To: <299695@nixpkgs.nixlore.dev>
References: <299695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299695#issuecomment-2026530595
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to solve the issue for me:

![Could not load libcdparanoia](https://github.com/NixOS/nixpkgs/assets/8355305/67bad1b7-dab1-42ab-b818-fa799b9f35d3)
Flac is also still missing from the format list, despite the wrapper configuration. Running k3b inside `nix shell nixpkgs#flac` fixes this.
