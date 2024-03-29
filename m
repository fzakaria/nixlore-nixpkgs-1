From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdlauncher-carbon: init at 2.0.20
Date: Fri, 29 Mar 2024 20:19:16 +0000
Message-ID: <297096.c2027698434@nixpkgs.nixlore.dev>
In-Reply-To: <297096@nixpkgs.nixlore.dev>
References: <297096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297096#issuecomment-2027698434
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `glfw` and `openal` might not be needed here, as Prism Launcher has a feature to override the versions shipped by LWJGL, while I assume GDLauncher does not

Makes sense, I've mentioned the feature to the dev and they seem interested in possibly adding in the future. For now, removing.
