From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 17:59:35 +0000
Message-ID: <355785.c2479621777@nixpkgs.nixlore.dev>
In-Reply-To: <355785@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#issuecomment-2479621777
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch just makes the application respect `CACHE_DIRECTORY` but still falls back to `tmp`. So you could upstream it if you want.
