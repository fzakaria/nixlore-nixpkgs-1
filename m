From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Thu, 28 Aug 2025 22:16:32 +0000
Message-ID: <405920.rc2308663480@nixpkgs.nixlore.dev>
In-Reply-To: <405920.patch.e7aa9836d28f@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev> <405920.patch.e7aa9836d28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#discussion_r2308663480
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchMazetteDeps/default.nix b/pkgs/build-support/fetchMazetteDeps/default.nix

I'm pretty opposed to this whole idea. I don't want to have a separate set of straight-off-of-GitHub-releases dependencies. I want them to be expressed in Nix so that we have actual provenance.
