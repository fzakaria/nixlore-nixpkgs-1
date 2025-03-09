From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-qt: Cant play multiplayer world and the audio is not working
Date: Sun, 09 Mar 2025 10:32:56 +0000
Message-ID: <380493.c2708787604@nixpkgs.nixlore.dev>
In-Reply-To: <380493@nixpkgs.nixlore.dev>
References: <380493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380493#issuecomment-2708787604
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. It's because the flatpak version is still packaging https://github.com/minecraft-linux/msa-manifest (https://github.com/flathub/io.mrarm.mcpelauncher/blob/master/io.mrarm.mcpelauncher.json#L91-L123), but it's said to be no longer needed in newer minecraft versions:

> Xbox live integration of Minecraft Bedrock 1.16.20 and later is mostly handled inside the native game binary itself (official Xbox Authentication Library) and no longer requires this project.
