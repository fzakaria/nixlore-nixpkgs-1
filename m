From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FLATHUB/FLATPAK ISSUE: Chrome & Chromium unable to install APPS
Date: Mon, 18 Dec 2023 23:04:31 +0000
Message-ID: <274331.c1861829978@nixpkgs.nixlore.dev>
In-Reply-To: <274331@nixpkgs.nixlore.dev>
References: <274331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274331#issuecomment-1861829978
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably due to these apps not having permission to access/write in the directories. You can [use this guide](https://askubuntu.com/questions/1086529/how-to-give-a-flatpak-app-access-to-a-directory) to add permissions to ~/.local/share/applications and ~/.local/share/icons directories. Really recommend using Flatseal, as it makes these changes way easier.
