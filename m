From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: deprecate strip
Date: Sun, 18 May 2025 11:43:43 +0000
Message-ID: <404512.c2888940960@nixpkgs.nixlore.dev>
In-Reply-To: <404512@nixpkgs.nixlore.dev>
References: <404512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404512#issuecomment-2888940960
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from it still being a big footgun if enabled, every available option is a maintenance liability, especially if rarely executed.  We shouldn't keep them around just for the sake of keeping them around.

If there's a valid usecase for it that's now been removed, whoever had that usecase is welcome to reintroduce the option, and maintain it.
