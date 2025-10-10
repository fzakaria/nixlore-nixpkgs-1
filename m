From: "noahgitsham" <noahgitsham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prismlauncher`: segfault on launch
Date: Fri, 10 Oct 2025 22:53:54 +0000
Message-ID: <399800.c3392522538@nixpkgs.nixlore.dev>
In-Reply-To: <399800@nixpkgs.nixlore.dev>
References: <399800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399800#issuecomment-3392522538
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue, and realised I was setting my qt theme in standalone home-manager, which was using a flake with an older nixpkgs version than my system configuration.

I updated the flake and switched to the new home-manager generation to fix this.
