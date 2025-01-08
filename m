From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Wed, 08 Jan 2025 08:26:32 +0000
Message-ID: <369915.c2577045563@nixpkgs.nixlore.dev>
In-Reply-To: <369915@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#issuecomment-2577045563
X-GitHub-Login: orvitpng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know about your environment, but the MangoHud toggle works fine on Prism Launcher for me. All you need to do is add `pkgs.mangohud` to your environment packages. Prism Launcher will find the Vulkan manifest of MangoHud using

Well, sure. Assuming that the system environment contains MongoHud, then everything works fine. The question is whether or not that should be included within the launcher wrapper itself (just like gamemode is). If not including this is intentional, you can disregard. I guess I had assumed that you would want to include this by default! Sorry.
