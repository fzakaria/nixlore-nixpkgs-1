From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 15:58:07 +0000
Message-ID: <396271.c2780871102@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780871102
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate on the configuring MySQL part, I'm not exactly aware of configurations relating to it in the FDM app itself. But FDM could potentially use a database internally for managing download lists, history, or settings, and might use MySQL as a option. It's also possible that the Qt SQL plugins are included somewhat automatically as part of FDM's build or deployment process by its developers, even if the core application doesn't heavily rely on external database connections.
