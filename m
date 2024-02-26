From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start: [glfw error 65542]: EGL: Failed to get EGL display: Success
Date: Mon, 26 Feb 2024 07:21:50 +0000
Message-ID: <290847.c1963464651@nixpkgs.nixlore.dev>
In-Reply-To: <290847@nixpkgs.nixlore.dev>
References: <290847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290847#issuecomment-1963464651
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kstaniek can you try running with [NixGL](https://github.com/nix-community/nixGL) to confirm?

@Arroquw I can't reproduce on NixOS; can you post a link to where you use it in your config, as well as the commit where it breaks?
