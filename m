From: "radex" <radex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Fri, 21 Nov 2025 09:16:36 +0000
Message-ID: <295363.c3562106802@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-3562106802
X-GitHub-Login: radex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexkirsz Just FYI, IIRC there was an analogous issues with some terminfo files. This won't cause kubernetes to fail to start, but is very annoying in development. A similar workaround could be presumably used to patch that.
