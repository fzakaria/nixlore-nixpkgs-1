From: "vodfsh" <vodfsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Carla-Patchbay lv2 shows Carla-Rack gui
Date: Sun, 30 Mar 2025 22:23:38 +0000
Message-ID: <273403.c2764773854@nixpkgs.nixlore.dev>
In-Reply-To: <273403@nixpkgs.nixlore.dev>
References: <273403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273403#issuecomment-2764773854
X-GitHub-Login: vodfsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commenting out [this line](https://github.com/NixOS/nixpkgs/blob/f706ef4c71bd797cf1dcc24f213902b97cac3ae7/pkgs/applications/audio/carla/default.nix#L97) fixes the issue, I'm not sure if it has any unwanted side effects yet
