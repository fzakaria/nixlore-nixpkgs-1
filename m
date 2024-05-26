From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Enable updateAutotoolsGnuConfigScriptsHook
Date: Sun, 26 May 2024 15:47:20 +0000
Message-ID: <313496.r2079671596@nixpkgs.nixlore.dev>
In-Reply-To: <313496@nixpkgs.nixlore.dev>
References: <313496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313496#pullrequestreview-2079671596
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, but just want these comments outside the `postPatch` so we can reword without causing further mass rebuilds.

Perhaps the comments should also mention FreeBSD so people don't remove them by accident ("well, I didn't see any /usr/bin/uname` *actually* being used...").
