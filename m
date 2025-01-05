From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Sun, 05 Jan 2025 20:28:13 +0000
Message-ID: <371189.c2571742089@nixpkgs.nixlore.dev>
In-Reply-To: <371189@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#issuecomment-2571742089
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw I'm not 100% sure `electron:node_headers` gets build by `electron:electron_dist_zip` but I saw the header file location mentioned in the ninja build file, so I'm hoping it does.
Though it wouldn't hurt us if we explicitly added `electron:node_headers` to the buildTargets list.

Edit: the number of build jobs didn't change when adding the other jobs, so I'm assuming it's not required.
