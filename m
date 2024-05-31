From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.lldb: add patch to remove origin variable
Date: Fri, 31 May 2024 03:42:46 +0000
Message-ID: <316045.r2089844994@nixpkgs.nixlore.dev>
In-Reply-To: <316045@nixpkgs.nixlore.dev>
References: <316045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316045#pullrequestreview-2089844994
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the lines that have origin can just be removed (i commented them out only to not break the patch) as they are not required.
