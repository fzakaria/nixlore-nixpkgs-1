From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psst: unstable-2023-05-13 -> unstable-2024-01-12
Date: Fri, 12 Jan 2024 16:40:54 +0000
Message-ID: <280477.rc1450688503@nixpkgs.nixlore.dev>
In-Reply-To: <280477.rc1450366997@nixpkgs.nixlore.dev>
References: <280477@nixpkgs.nixlore.dev> <280477.rc1450366997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280477#discussion_r1450688503
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/make-build-reproducible.patch b/pkgs/applications/audio/psst/make-build-reproducible.patch

The update script is supposed to have taken care of it but it had a bug, I've fixed the hash and the script.
