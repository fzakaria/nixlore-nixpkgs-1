From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.ddterm: Unable to find GJS
Date: Wed, 06 Dec 2023 01:47:32 +0000
Message-ID: <271803.c1841943625@nixpkgs.nixlore.dev>
In-Reply-To: <271803@nixpkgs.nixlore.dev>
References: <271803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271803#issuecomment-1841943625
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does indeed look for gjs in path:

https://github.com/ddterm/gnome-shell-extension-ddterm/blob/0a263a15a6ac82274ebf3e4f6b98e7b226e8188a/ddterm/app/dependencies.js#L94
