From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: fix hash mismatch
Date: Fri, 29 Nov 2024 21:09:32 +0000
Message-ID: <360201.c2508666529@nixpkgs.nixlore.dev>
In-Reply-To: <360201@nixpkgs.nixlore.dev>
References: <360201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360201#issuecomment-2508666529
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, thanks @aucub for handling this.

Upstream recently has been acting weird: they update existing releases with new build artifacts which cause the hash mismatch
