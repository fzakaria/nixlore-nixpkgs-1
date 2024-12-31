From: "Bwc9876" <Bwc9876@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owmods-gui: init at 0.15.0
Date: Tue, 31 Dec 2024 04:44:32 +0000
Message-ID: <369213.c2566128230@nixpkgs.nixlore.dev>
In-Reply-To: <369213@nixpkgs.nixlore.dev>
References: <369213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369213#issuecomment-2566128230
X-GitHub-Login: Bwc9876
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh interesting, if it's patching the game to be modded that most likely means its just failing to invoke the Heroic games URI to launch it (`com.epicgames.launcher://apps/starfish%3A601d0668cef146bd8eef75d43c6bbb0b%3AStarfish?action=launch&silent=true`) this could be a few issues, some of them not being because of the manager.
