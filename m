From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 02:04:54 +0000
Message-ID: <293838.c2036001762@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2036001762
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-n-n-a-l-e-e, I'm not requiring a perfect first implementation.
> 
> The issue is that the scope increased from ‘add a field to `meta`’ to ‘add a field to `meta` and also create a new guarantee for `src` to evaluate successfully in more contexts’, and that second bit is harder and more error-prone.

so we are not trying to guarantee that src evaluates correctly. the new implementation doesn't require src to evaluate meta attributes.
