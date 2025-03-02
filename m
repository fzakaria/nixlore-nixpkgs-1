From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waterfurnace_aurora: init at 1.5.8
Date: Sun, 02 Mar 2025 01:57:09 +0000
Message-ID: <386209.c2692511411@nixpkgs.nixlore.dev>
In-Reply-To: <386209@nixpkgs.nixlore.dev>
References: <386209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386209#issuecomment-2692511411
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient I saw that in https://github.com/NixOS/nixpkgs/pull/328736 you packaged `ghi` such that `src` is pulled from the source repo directly and not from rubygems. I'd like to do something similar here for `waterfurnace_aurora` so that it's easy to add `patches`. But I ran into trouble generating `gemset.nix` that way. How did you generate `gemset.nix` for `ghi`?
