From: "benwis" <benwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Mon, 23 Oct 2023 22:38:43 +0000
Message-ID: <261103.c1776132650@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1776132650
X-GitHub-Login: benwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I installed using your package, and it mostly works, except it cannot create or access ~/.config/lvim/config.lua on the first run. Somehow though, this error went away on the next run. The nerdfont iconset doesn't seem to be included as a dependency, and manually adding nerdfonts to the devshell doesn't seem to fix it
