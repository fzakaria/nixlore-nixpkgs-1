From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: Fix GameMode not being detected
Date: Fri, 29 Mar 2024 17:08:06 +0000
Message-ID: <299304.c2027503619@nixpkgs.nixlore.dev>
In-Reply-To: <299304@nixpkgs.nixlore.dev>
References: <299304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299304#issuecomment-2027503619
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been running an identical override for months and this does work fine. The module approach in the other PR seems a bit complex/messy and I don't feel it's necessary. Have you tested this PR on a system without gamemoded enabled?

Disabling GameMode causes a prompt to appear to give permission to GameMode to do its thing.

![image](https://github.com/NixOS/nixpkgs/assets/6444703/cb0a3a4d-7ffe-4ba2-b743-e24a5b13065c)

Unfortunately, this then takes over GNOME Shell and XIVLauncher has to be force-killed in a separate TTY.
