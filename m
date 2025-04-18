From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: add support for PCL
Date: Fri, 18 Apr 2025 06:40:05 +0000
Message-ID: <398393.r2777765086@nixpkgs.nixlore.dev>
In-Reply-To: <398393@nixpkgs.nixlore.dev>
References: <398393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398393#pullrequestreview-2777765086
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great stuff but I'm not sure it should be merged as-is, I think it would be preferable to keep 1.0.0 available. Ideally this PR would be exposed as another package such as `freecad-with-PCL` (or something along those lines) with a package override option to build `withPCL` support being exposed on the main package.
