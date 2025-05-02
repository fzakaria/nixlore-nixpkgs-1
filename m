From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-seek: init at 0.1.0
Date: Fri, 02 May 2025 16:49:14 +0000
Message-ID: <403577.c2847672065@nixpkgs.nixlore.dev>
In-Reply-To: <403577@nixpkgs.nixlore.dev>
References: <403577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403577#issuecomment-2847672065
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't have a Darwin machine you can start a GitHub Actions runner and connect to it via ssh to debug the problem. nixpkgs-review-gha provides a "build" workflow for that, you can just omit the packages input, disable all the systems you don't need and enable the upterm option, then you get a hostname in the build logs to which you can connect. For the system I would recommend using the aarch64-darwin runner as x86_64-darwin is kinda slow usually
