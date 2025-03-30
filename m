From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Sun, 30 Mar 2025 15:28:36 +0000
Message-ID: <394610.c2764614398@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2764614398
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think the code needs to be in Nixpkgs; we depend on plenty of tools like `patchelf` that aren’t. But if it is, we should probably make it MIT. Otherwise if someone copied code from elsewhere in Nixpkgs into the tool it could cause a headache.
