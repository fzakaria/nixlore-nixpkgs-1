From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: 5.8.3 -> 6.0.0
Date: Thu, 14 Nov 2024 15:12:54 +0000
Message-ID: <355512.c2476655389@nixpkgs.nixlore.dev>
In-Reply-To: <355512@nixpkgs.nixlore.dev>
References: <355512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355512#issuecomment-2476655389
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is a question, did you test the plugin? Because when I am sourcing the plugin manually I am getting `There was a problem finishing installing dependencies` and it appears to be an upstream issue. [olets/zsh-abbr#156](https://github.com/olets/zsh-abbr/issues/156)

Good catch - I should have mentioned that I hadn't gotten the chance to test it. 

Someone in that issue mentioned that adding `--recurse-submodules` fixed the issue within the Docker environment, and there's an argument in `fetchFromGithub` that does that. How are you sourcing the plugin manually? If I can get manual sourcing working, I can check if adding that argument fixes it.
