From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Mon, 15 Jan 2024 02:20:33 +0000
Message-ID: <279927.c1891201801@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1891201801
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cudatoolkit` should not be used anymore, as we now have split derivations that are more granular. The given CUDA capabilities are also not being taken into account here, and CUDA is still broken for Python as well.

I have fixed these things in #273665, but I haven't had the time to act on the feedback.
