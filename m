From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `update_installed_extensions.sh` will ALWAYS fail with the redhat.java (and possibly others) extensions
Date: Tue, 08 Oct 2024 20:17:06 +0000
Message-ID: <329271.c2400743139@nixpkgs.nixlore.dev>
In-Reply-To: <329271@nixpkgs.nixlore.dev>
References: <329271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329271#issuecomment-2400743139
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue still exists, even with the aforementioned "fix" of re-downloading the package. I suspect upstream repacks the extensions in some cases, which leads to a different FOD. May or may not be related to #347212, I don't actually know the full internals of extension FODs on nixpkgs so this may not be true.
