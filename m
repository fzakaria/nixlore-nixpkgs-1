From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Thu, 28 Mar 2024 10:03:45 +0000
Message-ID: <291750.c2024824450@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-2024824450
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur Yea, I've come to largely the same conclusion that we don't need one to one kernel param compatibility. I'm also adding systemd's debug shell service in a separate PR (https://github.com/NixOS/nixpkgs/pull/299717), so that provides even more functionality similar to what we have in scripted stage 1.

We'll just have to document the differences in the cmdline options.
