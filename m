From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixseparatedebuginfod: use system jemalloc
Date: Fri, 29 Mar 2024 21:12:47 +0000
Message-ID: <300025.c2027742173@nixpkgs.nixlore.dev>
In-Reply-To: <300025@nixpkgs.nixlore.dev>
References: <300025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300025#issuecomment-2027742173
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I did not know about this setup hook.
Note that nixseparatedebuginfod does not support darwin as separatedebuginfo is disabled on darwin. I should add this in meta.
