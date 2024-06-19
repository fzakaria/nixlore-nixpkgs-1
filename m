From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: fix sndioSupportFlag and evdevSupport flags
Date: Wed, 19 Jun 2024 14:16:16 +0000
Message-ID: <320789.r2128423680@nixpkgs.nixlore.dev>
In-Reply-To: <320789@nixpkgs.nixlore.dev>
References: <320789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320789#pullrequestreview-2128423680
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested that the assert works by trying to build `waybar.override {sndioSupport = false;}` and `waybar.override {sndioSupport = false; cavaSupport = false;}`, everything is as expected. Thanks!

---

Result of `nixpkgs-review pr 320789` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- waybar

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
