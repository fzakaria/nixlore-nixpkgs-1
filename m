From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Tue, 16 Apr 2024 16:57:45 +0000
Message-ID: <303912.c2059538899@nixpkgs.nixlore.dev>
In-Reply-To: <303912@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#issuecomment-2059538899
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uhh… there's a bunch of non-executable stuff in `$out/bin` which shouldn't be there. is the program exprecting these files in the same directory and subdirectories?
