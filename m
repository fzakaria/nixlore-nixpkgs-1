From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black (python) is broken due to missing grammars
Date: Fri, 15 Mar 2024 01:03:40 +0000
Message-ID: <288380.c1998719001@nixpkgs.nixlore.dev>
In-Reply-To: <288380@nixpkgs.nixlore.dev>
References: <288380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288380#issuecomment-1998719001
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still running into this intermittently. I updated nixpkgs and it went away, and now it's come back. I'm not sure how to debug this. Currently my flake.lock shows revision https://github.com/NixOS/nixpkgs/commit/3030f185ba6a4bf4f18b87f345f104e6a6961f34

It occurs on a wide variety of python files, so it doesn't seem related to the input (even though the only bug report relating to this on the black repo is a race condition that only occurred on some files: https://github.com/psf/black/issues/673)
