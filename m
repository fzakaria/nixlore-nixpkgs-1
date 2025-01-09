From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql with pythonSupport = true
Date: Thu, 09 Jan 2025 13:44:23 +0000
Message-ID: <372333.c2580208891@nixpkgs.nixlore.dev>
In-Reply-To: <372333@nixpkgs.nixlore.dev>
References: <372333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372333#issuecomment-2580208891
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `python3` should be in `nativeBuildInputs`, not `buildInputs`.
