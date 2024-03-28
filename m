From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.libiconv: switch to libiconvReal and add to darwin-aliases
Date: Thu, 28 Mar 2024 21:54:37 +0000
Message-ID: <299613.c2026199565@nixpkgs.nixlore.dev>
In-Reply-To: <299613@nixpkgs.nixlore.dev>
References: <299613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299613#issuecomment-2026199565
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn’t do a full bootstrap, but I did confirm libiconv built after changing it to use `--replace-fail`.
