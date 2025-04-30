From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: set ozone-platform-hint=auto for wayland
Date: Wed, 30 Apr 2025 16:20:49 +0000
Message-ID: <403005.c2842544292@nixpkgs.nixlore.dev>
In-Reply-To: <403005@nixpkgs.nixlore.dev>
References: <403005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403005#issuecomment-2842544292
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use of `platform-hint=x11` is deliberate to make this work under wayland. See https://github.com/NixOS/nixpkgs/pull/401864#issuecomment-2832944462
