From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: use electron_27
Date: Thu, 26 Oct 2023 11:52:54 +0000
Message-ID: <263531.rc1373034008@nixpkgs.nixlore.dev>
In-Reply-To: <263531.rc1372800927@nixpkgs.nixlore.dev>
References: <263531@nixpkgs.nixlore.dev> <263531.rc1372800927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263531#discussion_r1373034008
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -8,7 +8,7 @@
>  , nodejs
>  , fetchYarnDeps
>  , fixup_yarn_lock
> -, electron_24
> +, electron_27

Following the upstream supported version unless there are significant reasons not to do so seems the most logical to me, but my opinion is not that strong. I haven't tested screen sharing with the electron 27 version, but given the upstream support I would assume it works?

The main reason for this PR is that `electron_24` has been marked as insecure on `nixos-unstable`.
