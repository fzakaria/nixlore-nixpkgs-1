From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Tue, 06 Feb 2024 14:07:17 +0000
Message-ID: <286746.c1929750856@nixpkgs.nixlore.dev>
In-Reply-To: <286746@nixpkgs.nixlore.dev>
References: <286746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286746#issuecomment-1929750856
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you require an update to any package, please move it out of nodePackages to get updates to it easily.

It's for wrangler and it uses bazel for the workerd parts which is not really feasible for me currently
