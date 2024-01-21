From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL broken in firefox-bin 121.0.1
Date: Sun, 21 Jan 2024 08:53:01 +0000
Message-ID: <282112.c1902558431@nixpkgs.nixlore.dev>
In-Reply-To: <282112@nixpkgs.nixlore.dev>
References: <282112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282112#issuecomment-1902558431
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally you can expect troubles with mesa if your OS version (23.11) differs significantly from where your package comes from (unstable 24.05 in this case?)
