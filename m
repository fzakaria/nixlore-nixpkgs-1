From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: buildComposerProject fails due to a missing plug-in
Date: Sat, 13 Jul 2024 17:01:52 +0000
Message-ID: <326835.c2226997077@nixpkgs.nixlore.dev>
In-Reply-To: <326835@nixpkgs.nixlore.dev>
References: <326835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326835#issuecomment-2226997077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, [no more fire hazard](https://github.com/jtojnar/nixfiles/pull/12) on my server.

Probably not worth the effort of doing anything about the version number when the plug-in is going away. So I at least [opened a PR](https://github.com/NixOS/nixpkgs/pull/326864) fixing the `mkComposerRepository` example.
