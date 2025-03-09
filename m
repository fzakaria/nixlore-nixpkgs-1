From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: refactor to use GitHub release
Date: Sun, 09 Mar 2025 22:27:20 +0000
Message-ID: <388201.c2709103978@nixpkgs.nixlore.dev>
In-Reply-To: <388201@nixpkgs.nixlore.dev>
References: <388201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388201#issuecomment-2709103978
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, this is packing a binary, and while it isn't linking to something now, it could happen in the future. Should we include `autoPatchelfHook` now or wait until/if something breaks and then fix it?
