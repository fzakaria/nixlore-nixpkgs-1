From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_{5,6,7}: use new apple sdk pattern
Date: Fri, 03 Jan 2025 21:14:12 +0000
Message-ID: <370672.c2569825776@nixpkgs.nixlore.dev>
In-Reply-To: <370672@nixpkgs.nixlore.dev>
References: <370672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370672#issuecomment-2569825776
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the last two commits, affected packages have been failing since long:

https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.keras.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.jaxopt.aarch64-darwin

I'll stop trying to fix more packages on Darwin, it's like pulling in an infinite number of irrelevant package patches. There's no rebuild on Linux anyway.
