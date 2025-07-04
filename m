From: "Code-Cleanser" <Code-Cleanser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ungoogled-chromium: Freezes on startup
Date: Fri, 04 Jul 2025 02:40:43 +0000
Message-ID: <422005.c3034244745@nixpkgs.nixlore.dev>
In-Reply-To: <422005@nixpkgs.nixlore.dev>
References: <422005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422005#issuecomment-3034244745
X-GitHub-Login: Code-Cleanser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I managed to fix the error, at least for me. I ran this command

sudo rm -rf ~/.config/chromium ~/.cache/chromium
sudo chmod 1777 /dev/shm


this fixed the issues for me at least. Does it fix it for you?
