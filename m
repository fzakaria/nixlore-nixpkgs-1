From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.netbox-floorplan-plugin: init at 0.6.0
Date: Thu, 09 Jan 2025 15:34:41 +0000
Message-ID: <367107.c2580583399@nixpkgs.nixlore.dev>
In-Reply-To: <367107@nixpkgs.nixlore.dev>
References: <367107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367107#issuecomment-2580583399
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested on a fresh instance today (running 4.1.10 from #368036). The plugin is working fine.
> 
> It would be helpful if you could please check at the logs of your netbox instance/ your browser to check if an error has occurred somewhere. If an error has occurred, please share the logs and let's figure out if this is packaging related or an upstream issue.

Figured it out. Had to run `netbox-manage collectstatic`, because the netbox instance had been started before. Sorry that I forgot to check before.
