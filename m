From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-cli: remove unused input
Date: Fri, 26 Apr 2024 18:15:01 +0000
Message-ID: <300967.c2079890409@nixpkgs.nixlore.dev>
In-Reply-To: <300967@nixpkgs.nixlore.dev>
References: <300967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300967#issuecomment-2079890409
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to fix this in the packaging so it actually uses /etc in its library. Usually there is a configure flag for that.
