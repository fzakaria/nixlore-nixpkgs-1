From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate: switch to `gcc-13`, disable blanket `-Werror`
Date: Tue, 19 Mar 2024 01:59:16 +0000
Message-ID: <295148.r1944899422@nixpkgs.nixlore.dev>
In-Reply-To: <295148@nixpkgs.nixlore.dev>
References: <295148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295148#pullrequestreview-1944899422
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirmed the presence of the boringssl warnings breaking the build. I then built this PR on my x86_64 NixOS master and got a working `curl_chrome110`.

Reviewed-by: ivan <ivan@users.noreply.github.com>
