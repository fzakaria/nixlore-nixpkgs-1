From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.7.0 -> 0.8.0
Date: Sun, 19 Nov 2023 20:27:20 +0000
Message-ID: <267874.c1817967892@nixpkgs.nixlore.dev>
In-Reply-To: <267874@nixpkgs.nixlore.dev>
References: <267874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267874#issuecomment-1817967892
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vs49688 FYI, the icon is gone even when installing system-wide. I managed to reproduce and with git-bisect narrowed it down. I've filed an upstream bug for now at least: https://github.com/dweymouth/supersonic/issues/288
