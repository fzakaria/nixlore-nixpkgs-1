From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] go_1_22/buildGo122Module: remove
Date: Sun, 30 Mar 2025 17:00:15 +0000
Message-ID: <394017.c2764647823@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017#issuecomment-2764647823
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @katexochen, we could probably drop nomad 1.7 at this point. They require building with specific versions of go, and while 1.8 still is on 1.22 too, it's at least more likely to be fine.
