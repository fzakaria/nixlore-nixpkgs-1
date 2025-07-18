From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: issue with selinux
Date: Fri, 18 Jul 2025 01:04:12 +0000
Message-ID: <414135.c3086193836@nixpkgs.nixlore.dev>
In-Reply-To: <414135@nixpkgs.nixlore.dev>
References: <414135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414135#issuecomment-3086193836
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is really an issue with Podman. If you try to run `podman start mydistroboxname` you will get the same error.
