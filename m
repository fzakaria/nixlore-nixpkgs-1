From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Fri, 10 Jan 2025 20:48:22 +0000
Message-ID: <371189.r2543751156@nixpkgs.nixlore.dev>
In-Reply-To: <371189@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#pullrequestreview-2543751156
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't expect you to add the parameters needed to make the tarball reproducible on your own, well done.

Comparing `electron-bin.headers` with `electron-source.electron.header` in `diffoscope` also looks good, thanks :)

I think I want to build all electron versions and not just `electron_33` over the night, throw `diffoscope` at the results, report back and then merge.

Merging this together with #371868 is also a good idea, even if not strictly necessary :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
