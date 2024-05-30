From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: 0.2.0 -> 0.2.1
Date: Thu, 30 May 2024 08:12:49 +0000
Message-ID: <315310.c2138953908@nixpkgs.nixlore.dev>
In-Reply-To: <315310@nixpkgs.nixlore.dev>
References: <315310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315310#issuecomment-2138953908
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now would indeed be a good time for refactors. What exactly do you have in mind?

In relation to https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2135097739, I was thinking of making `flavor` and `accent` accessible as an override instead. Here's my current draft https://github.com/isabelroses/nixpkgs/blob/ctp-standards/pkgs/by-name/ca/catppuccin-cursors/package.nix, if you would like to see what I have in mind.
