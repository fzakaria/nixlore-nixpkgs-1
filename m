From: "siddharth-narayan" <siddharth-narayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays have incorrect `stdenv.hostPlatform` starting in NixOS 24.05
Date: Fri, 04 Oct 2024 21:48:46 +0000
Message-ID: <325318.c2394714373@nixpkgs.nixlore.dev>
In-Reply-To: <325318@nixpkgs.nixlore.dev>
References: <325318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325318#issuecomment-2394714373
X-GitHub-Login: siddharth-narayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understood what the error and why it was happening, mixing i686 and x86_64 doesn't go well obviously. What I didn't understand was why ```ibm-sw-tpm2``` was being built as i686. But when I went to double check, there is indeed another derivation for it that is i686. So although I don't know why _that's_ there, I think you're right that at least my problem doesn't have anything to do with stub-ld. Thanks for the help!

Now I'm wondering if this is even a real issue with nixos or maybe my problem is separate.
