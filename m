From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprland: hyprctl version missing
Date: Tue, 04 Jun 2024 18:23:32 +0000
Message-ID: <317234.c2148143717@nixpkgs.nixlore.dev>
In-Reply-To: <317234@nixpkgs.nixlore.dev>
References: <317234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317234#issuecomment-2148143717
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, when I downgraded Hyprland I forgot to consider that the commit which picked up environment variables for version substitution was no longer included.
How bad is the situation? If it's very important I can make a quick PR later. Otherwise, I would prever waiting for the next version.
