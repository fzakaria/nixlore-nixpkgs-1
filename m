From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wehat-uos: link license to prevent being garbage collected
Date: Mon, 22 Apr 2024 16:38:47 +0000
Message-ID: <305929.c2070167274@nixpkgs.nixlore.dev>
In-Reply-To: <305929@nixpkgs.nixlore.dev>
References: <305929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305929#issuecomment-2070167274
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because if I understand correctly, it is easy to keep these dependencies by adding:
```keep-outputs = true;```
to the `nix.conf`. It will do the trick.

Also, trying to use `ln` make system believe it is live seems pretty hacking (for me), and may considered out-of-scope for this package. However, if it is believed to be useful, I will consider to merge.
