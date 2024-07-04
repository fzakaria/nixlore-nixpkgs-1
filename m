From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage2: ensure / is owned by root
Date: Thu, 04 Jul 2024 14:34:43 +0000
Message-ID: <320643.c2209140474@nixpkgs.nixlore.dev>
In-Reply-To: <320643@nixpkgs.nixlore.dev>
References: <320643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320643#issuecomment-2209140474
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this wouldn't do anything about anything under / being owned by root, right?  Could we maybe do something to stop people creating broken installations like this in the first place?
