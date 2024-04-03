From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: 1.0.0-alpha.0 -> 1.1.0
Date: Wed, 03 Apr 2024 09:40:50 +0000
Message-ID: <296846.c2034067455@nixpkgs.nixlore.dev>
In-Reply-To: <296846@nixpkgs.nixlore.dev>
References: <296846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296846#issuecomment-2034067455
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works here on sway (though it runs quite sluggish). I have on startup
```
2024-04-03T09:36:08.780155Z  INFO onagre: Starting onagre
2024-04-03T09:36:08.780256Z ERROR onagre::app::style: Failed to parse theme "/home/teto/.config/onagre/theme.scss": Failed to open config file
2024-04-03T09:36:08.780268Z  WARN onagre::app::style: Failing back to default theme
```
The border is black since it doesn't seem to load any fallback scss. Would it be possible to add the official default scss (I assume there is one) in the derivation so that one can either copy/paste it or reference the theme.scss from the derivation (via home-manager for instance) ?
