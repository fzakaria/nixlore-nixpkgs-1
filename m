From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] symphony: init at 5.7.2 and rPackages.Rsymphony
Date: Fri, 19 Apr 2024 13:35:49 +0000
Message-ID: <305301.c2066604828@nixpkgs.nixlore.dev>
In-Reply-To: <305301@nixpkgs.nixlore.dev>
References: <305301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305301#issuecomment-2066604828
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you need your override, just add the missing dependencies for symphony (cgl & clp) to `buildInputs`. May as well move `pkg-config` to  `nativeBuildInputs` too.
