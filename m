From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d.application: 7.2 -> 7.3
Date: Fri, 12 Apr 2024 15:02:36 +0000
Message-ID: <303120.r1997528454@nixpkgs.nixlore.dev>
In-Reply-To: <303120@nixpkgs.nixlore.dev>
References: <303120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303120#pullrequestreview-1997528454
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Currently requires a workaround with setting JAVA_TOOL_OPTIONS env with 
`-Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true` value to work(haven't tested on amdgpu) will open a separate issue(#303646). 
It's affected on both 7.2 and 7.3 as well　So the pr itself doesn't seems to be breaking　anything new

Reviewed-by: ashuramaruzxc <ashuramaruzxc@users.noreply.github.com>
