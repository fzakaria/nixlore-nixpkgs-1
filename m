From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-llvm-cov: 0.5.33 -> 0.5.35
Date: Tue, 31 Oct 2023 14:29:46 +0000
Message-ID: <261650.c1787334204@nixpkgs.nixlore.dev>
In-Reply-To: <261650@nixpkgs.nixlore.dev>
References: <261650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261650#issuecomment-1787334204
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you send the patches to me or give me an URL to pull from?

I put it in https://github.com/NixOS/nixpkgs/pull/261650#issuecomment-1786206678, you should be able to just copy it to your clipboard and then do `wl-paste -n | patch -p1` assuming Wayland. The hash change will probably get rejected though so you'll have to fix that. Or you can just apply it manually (like, by editing the file and using the patch as a reference).

---

Also, you should include this patch in the first commit and then carry it through all the other commits, so that each one can build properly. Keep in mind you'll have to update the hash every time.
