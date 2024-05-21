From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Tue, 21 May 2024 18:28:15 +0000
Message-ID: <309075.c2123201588@nixpkgs.nixlore.dev>
In-Reply-To: <309075@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#issuecomment-2123201588
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wuyoli I've downgraded hyprland by a few commits, can you test whether it's all working?
https://github.com/fufexan/nixpkgs/commit/7c60f015be81a848bf1eaa5353327098c53644c2
If this works alright I'll open another PR downgrading hyprland and hyprwayland-scanner, so that we can get them working right before the branch off.
