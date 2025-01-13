From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp3: 3.9.0 -> 3.10.3
Date: Mon, 13 Jan 2025 19:35:35 +0000
Message-ID: <369808.c2588027141@nixpkgs.nixlore.dev>
In-Reply-To: <369808@nixpkgs.nixlore.dev>
References: <369808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369808#issuecomment-2588027141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The errors in the nixpkgs-review seem related to remmina only. Freerdp3 can be built successfully.

Remmina is one of the main consumers of freerdp3. If it doesn't build, we shouldn't merge this PR.
