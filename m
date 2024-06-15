From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcaselector: move makeWrapper to preFixup
Date: Sat, 15 Jun 2024 15:58:49 +0000
Message-ID: <320069.c2170041812@nixpkgs.nixlore.dev>
In-Reply-To: <320069@nixpkgs.nixlore.dev>
References: <320069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320069#issuecomment-2170041812
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would that not incur double wrapping?

No, why would it? Automatic wrapping is disabled, and you are wrapping manually.
