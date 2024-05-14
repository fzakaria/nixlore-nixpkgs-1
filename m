From: "f4z3r" <f4z3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajitPackages.sofa: init at 2024-04-30
Date: Tue, 14 May 2024 18:45:15 +0000
Message-ID: <308073.c2110900333@nixpkgs.nixlore.dev>
In-Reply-To: <308073@nixpkgs.nixlore.dev>
References: <308073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308073#issuecomment-2110900333
X-GitHub-Login: f4z3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sofa uses `rofi` (x11, not wayland) for the prompting (or you can configure it to use `fzf` instead, or use xwayland for rofi). The look and feel of the program is then based on your personal rofi configuration. `sofa` just patches the commands together, does the parameter substitution, default injections, etc. So when you want to try it out, you will need to either have `rofi` or `fzf` on your system (and configure `sofa` accordingly when using `fzf`).

> Does sofa bring the fading in screenshots or is it some external wayland process ?

I am not sure what you are asking here. If you are talking about the fading in and out of the prompt windows, that is defined based on your compositor.

Regarding the star count: Yeah I know. It is a very new software project, and I don't advertise about such stuff. But I might give it a go, since everyone I have shown it so far has ended up using it.

I will update the PR to use the newest version with the `luatext` dependency asap.
