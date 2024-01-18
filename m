From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: raise ulimit on darwin
Date: Thu, 18 Jan 2024 04:16:38 +0000
Message-ID: <281232.r1828747742@nixpkgs.nixlore.dev>
In-Reply-To: <281232@nixpkgs.nixlore.dev>
References: <281232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281232#pullrequestreview-1828747742
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. i did not see the failure on x64 darwin (default 256) but i backed the file descriptors down to 225 and reproduced failure. so i guess max open files is nondeterministic.

Reviewed-by: ghost <ghost@users.noreply.github.com>
