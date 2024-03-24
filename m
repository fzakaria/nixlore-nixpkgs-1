From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable amd gpu support
Date: Sun, 24 Mar 2024 20:46:47 +0000
Message-ID: <298135.c2016938201@nixpkgs.nixlore.dev>
In-Reply-To: <298135@nixpkgs.nixlore.dev>
References: <298135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298135#issuecomment-2016938201
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry everyone, 

I had a typo (rcom instead of rocm) in my nixpkgs option setting, and did not realize that this is not checked against an options list, and silently fails. 

Now that I have the above PR building locally, it seems to error when running `patchelf` after the wrapping phase. If I comment out the `patchelf` step this actually builds and works correctly for me. Are both of these stages really needed?
