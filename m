From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: Correct podman systemd service name
Date: Mon, 21 Jul 2025 13:16:32 +0000
Message-ID: <425170.c3096756144@nixpkgs.nixlore.dev>
In-Reply-To: <425170@nixpkgs.nixlore.dev>
References: <425170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425170#issuecomment-3096756144
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Updated tests to account for new behavior, additionally fixed a bug that caused duplicate service to be created if serviceName was modified
