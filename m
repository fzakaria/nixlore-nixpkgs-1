From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 09 Jun 2024 16:12:53 +0000
Message-ID: <274052.rc1632345462@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1632345462
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,80 @@
> +# Draupnir (Matrix Moderation Tool) {#module-services-draupnir}

@teutat3s (sorry for replying this way, github only allows threading in diff comments...)
In reply to [your comment about tests](https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-2155708655)

I'm aware that draupnir doesnt officially support pantalaimon (see module warns), thanks for reminding me though, given i'd completely forgotten (and tbh just copied the tests for mjolnir)

I wonder if i should drop the tests *with* pantalaimon? or well, at least rework it to not use pantal...
