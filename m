From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-actions-runner: 3.0.1 -> 3.1.0
Date: Wed, 13 Dec 2023 19:22:35 +0000
Message-ID: <266500.c1854571217@nixpkgs.nixlore.dev>
In-Reply-To: <266500@nixpkgs.nixlore.dev>
References: <266500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266500#issuecomment-1854571217
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The container probably fails to start since there is no /bin/sleep only:
![image](https://github.com/NixOS/nixpkgs/assets/80165193/a72ee976-dfd5-4b30-8444-71d53e5f3867)
