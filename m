From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtunnel: init at unstable-2023-10-16
Date: Fri, 29 Dec 2023 13:46:16 +0000
Message-ID: <277487.r1799005581@nixpkgs.nixlore.dev>
In-Reply-To: <277487@nixpkgs.nixlore.dev>
References: <277487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277487#pullrequestreview-1799005581
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The only suggestion I have is to add a `meta.mainProgram`. As this has a `client` and a `server` programs, not sure what could be put here as the main program.

Reviewed-by: WolfangAukang <WolfangAukang@users.noreply.github.com>
