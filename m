From: "Tanja-4732" <Tanja-4732@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-over: init at 4.4.6
Date: Tue, 08 Jul 2025 02:08:01 +0000
Message-ID: <416443.c3047113818@nixpkgs.nixlore.dev>
In-Reply-To: <416443@nixpkgs.nixlore.dev>
References: <416443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416443#issuecomment-3047113818
X-GitHub-Login: Tanja-4732
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found the way the installer works in `pdf-over-gui/src/main/resources/izpack-linux/install.xml` of the projects repo;  
I'll try to find a way to only obtain the main application file(s), and avoid the IzPack installer
