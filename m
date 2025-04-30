From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: set ozone-platform-hint=auto for wayland
Date: Wed, 30 Apr 2025 15:40:06 +0000
Message-ID: <403005.c2842422791@nixpkgs.nixlore.dev>
In-Reply-To: <403005@nixpkgs.nixlore.dev>
References: <403005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403005#issuecomment-2842422791
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tl;dr Cursor breaks under wayland with the "auto" flag -- it never renders the editor. (They've hacked up vscode itself and broke something.)

Thanks for the PR. I recently changed the platform hint away from auto to x11 as "auto" was preventing the editor from opening under wayland. (Some older versions of chromium break under an "auto" platform hint flag; cursor is a bit behind in its vscode base.)

Can you describe the bug for me? Please include details of your system (including window manager and your specific use case.)
