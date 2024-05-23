From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.13.1 -> 3.13.2
Date: Thu, 23 May 2024 11:46:31 +0000
Message-ID: <313794.c2126909110@nixpkgs.nixlore.dev>
In-Reply-To: <313794@nixpkgs.nixlore.dev>
References: <313794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313794#issuecomment-2126909110
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that there is no change in dependencies and successfully ran the unconfined module tests on Linux x86-64.

The confined test fails because `pleroma_ctl` is called with `RUNTIME_DIRECTORY=/run/akkoma:/run/confinement/akkoma`.
