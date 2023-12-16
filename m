From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: 0.8.5 -> 0.10.0
Date: Sat, 16 Dec 2023 20:34:44 +0000
Message-ID: <274806.c1858925300@nixpkgs.nixlore.dev>
In-Reply-To: <274806@nixpkgs.nixlore.dev>
References: <274806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274806#issuecomment-1858925300
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working for me on x86_64-linux. I'm not sure why you changed it to not use rec but it doesn't seem to break nix-update so it's probably fine (I can't figure out how to test nixpkgs-update)
