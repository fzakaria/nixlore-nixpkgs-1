From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `80d43970`
Date: Thu, 11 Jul 2024 02:21:50 +0000
Message-ID: <325146.c2221862678@nixpkgs.nixlore.dev>
In-Reply-To: <325146@nixpkgs.nixlore.dev>
References: <325146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325146#issuecomment-2221862678
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I noticed is that nixpkgs is still on triton 2.1 with torch 2.3. I think these should ideally be synchronised (not saying this is the cause of your problem though). I think upstream triton has stopped adding git tags for their releases, hence probably nobody noticed (https://github.com/triton-lang/triton/tags vs https://pypi.org/project/triton/#history),
