From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 11:43:04 +0000
Message-ID: <300051.rc1545305695@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1544965215@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1544965215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545305695
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/ffmpeg-filepicker.patch b/pkgs/by-name/vd/vdhcoapp/ffmpeg-filepicker.patch
> @@ -0,0 +1,46 @@
> +diff --git a/src/converter.js b/src/converter.js
> +index af7b4c3..20da407 100644
> +--- a/src/converter.js
> ++++ b/src/converter.js
> +@@ -1,4 +1,4 @@
> +-import open from 'open';
> ++function open() {}

as the import statement could not be used this was simply a quick fix, forgotten to be removed, it is now replaced with `const open = import('open')`
