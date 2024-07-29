From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Mon, 29 Jul 2024 13:49:21 +0000
Message-ID: <323397.c2256001740@nixpkgs.nixlore.dev>
In-Reply-To: <323397@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#issuecomment-2256001740
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure about solving the 1st issue. I can take a look, but if you have any suggestions please let me know.

For issue 2, there's a line in the Plex.sh startup script that comes with the snap:
```
# Disable wayland unless the user has set the value before
export DISABLE_WAYLAND=${DISABLE_WAYLAND:-1}
```
So, they disable by default which suggests to me that they don't support Wayland natively? I'm unsure how to confirm this definitively though.
