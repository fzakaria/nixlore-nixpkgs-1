From: "Squawkykaka" <Squawkykaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.14
Date: Sun, 27 Apr 2025 00:56:23 +0000
Message-ID: <396716.c2832838660@nixpkgs.nixlore.dev>
In-Reply-To: <396716@nixpkgs.nixlore.dev>
References: <396716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396716#issuecomment-2832838660
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably what happened was one of them got pushed to stable and it worked, then an update was pushed to a seperate package like the nvidia drivers which broke it. It could also be that the nvidia drivers are referencing the old kernel package instead of the new one. I’m also using the zen kernel so it’s not a problem specifically for latest
