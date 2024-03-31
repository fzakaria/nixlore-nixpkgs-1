From: "willswats" <willswats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Hyprshade not having default shaders
Date: Sun, 31 Mar 2024 14:05:07 +0000
Message-ID: <300424.r1970271317@nixpkgs.nixlore.dev>
In-Reply-To: <300424@nixpkgs.nixlore.dev>
References: <300424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300424#pullrequestreview-1970271317
X-GitHub-Login: willswats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, I just realised that the systemd user service provided by `hyprshade install` cannot find the shaders when using `postInstall`, but changing it to `postFixup` fixes this, so perhaps change that. You can test this by using my fix for the systemd user service here #299984 and after following the [instructions for scheduling on Hyprshade's README](https://github.com/loqusion/hyprshade?tab=readme-ov-file#scheduling).
