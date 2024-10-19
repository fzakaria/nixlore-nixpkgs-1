From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No DNS inside podman containers of gitea-actions-runner
Date: Sat, 19 Oct 2024 13:02:43 +0000
Message-ID: <340479.c2423836115@nixpkgs.nixlore.dev>
In-Reply-To: <340479@nixpkgs.nixlore.dev>
References: <340479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340479#issuecomment-2423836115
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that even after switching from Podman to docker I still had podman networking settings enabled
