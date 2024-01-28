From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding doesn't seem to relink pipewire-pulse service/socket files
Date: Sun, 28 Jan 2024 19:38:40 +0000
Message-ID: <284600.c1913700391@nixpkgs.nixlore.dev>
In-Reply-To: <284600@nixpkgs.nixlore.dev>
References: <284600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284600#issuecomment-1913700391
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the other services in there, they seem like they are from home-manager. Is there a way to properly fix this situation? I'm not sure how this symlink will hold up for the future.
