From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.27.4 -> 1.27.5
Date: Thu, 17 Apr 2025 18:34:35 +0000
Message-ID: <399387.c2813743559@nixpkgs.nixlore.dev>
In-Reply-To: <399387@nixpkgs.nixlore.dev>
References: <399387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399387#issuecomment-2813743559
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can now remove the zlib-ng patch and replace it with `zlib-ng = zlib-ng.override { withZlibCompat = true; };`

Is it related to this release of `nginx`? Or is it an orthogonal issue? If it's orthogonal I'd suggest doing it in a separate PR.
