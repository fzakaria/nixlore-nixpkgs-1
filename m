From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Mon, 19 May 2025 16:39:31 +0000
Message-ID: <384691.rc2096125154@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc2094133244@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc2094133244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2096125154
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/disable-overlay-build.patch b/pkgs/applications/networking/mumble/disable-overlay-build.patch

@felixsinger Sadly yes. Even after disabling the overlay in the build options, the script still runs. That is maybe something that I can report as a bug upstream. -> https://github.com/mumble-voip/mumble/issues/6816
        

Disabling the overlay for darwin seems like a smart idea anyway though, as it documents that its build does not (yet) work. I'll add that to the commit that introduces the patch.
