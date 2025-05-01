From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: set ozone-platform-hint=auto for wayland
Date: Thu, 01 May 2025 07:15:09 +0000
Message-ID: <403005.c2844238881@nixpkgs.nixlore.dev>
In-Reply-To: <403005@nixpkgs.nixlore.dev>
References: <403005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403005#issuecomment-2844238881
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebooting, I ran into the graphical corruption issue under `hint=auto` that gets resolved by `hint=x11`. I don't know what happened but I'm with you on staying on x11 for now.
