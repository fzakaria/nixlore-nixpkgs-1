From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: set ozone-platform-hint=auto for wayland
Date: Thu, 01 May 2025 18:20:00 +0000
Message-ID: <403005.c2845419562@nixpkgs.nixlore.dev>
In-Reply-To: <403005@nixpkgs.nixlore.dev>
References: <403005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403005#issuecomment-2845419562
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P.S. The root issue seems to be a problem with libEGL (and this problem is pervasive under Wayland), see https://github.com/NixOS/nixpkgs/issues/372135
