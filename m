From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Fix building with rocmSupport
Date: Fri, 29 Dec 2023 02:07:57 +0000
Message-ID: <277415.c1871676506@nixpkgs.nixlore.dev>
In-Reply-To: <277415@nixpkgs.nixlore.dev>
References: <277415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277415#issuecomment-1871676506
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR.

Note that with the current version, rocm and opencl builds fail to build. The build error has been since fixed upstream, but I will make a separate version bump PR.

With a version bump, I tested all combinations of rocmSupport, openclSupport, and openblasSupport, and the package builds only when exactly one of those is enabled, so the assert seems correct to me.
