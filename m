From: "jokeks" <jokeks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running flatpak applications on NixOS crashes with segmentation fault
Date: Sun, 09 Feb 2025 16:21:20 +0000
Message-ID: <365726.c2646383173@nixpkgs.nixlore.dev>
In-Reply-To: <365726@nixpkgs.nixlore.dev>
References: <365726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365726#issuecomment-2646383173
X-GitHub-Login: jokeks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same problem.  I can confirm, after removing sweethome3d.application from nixos config, all flatpak's wouldn't  segfault anymore.
