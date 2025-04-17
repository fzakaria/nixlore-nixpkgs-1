From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Thu, 17 Apr 2025 16:46:12 +0000
Message-ID: <399014.c2813528577@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2813528577
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever, @riking: took at stab at excluding 32bit x86. I think this does the right thing (it did in my manual test) but the approach changed a little bit. PTAL.

For multilib, I didn't look into this and I am not familiar with how it works there (or here).

> Also, is including leaf frame pointers covered in all the existing practice? I forget if it is still omitted if a leaf function has no stack usage.

Fedora/Arch do it, didn't check Ubuntu.
