From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-ganesha: add tools output for mount.9P helper
Date: Sun, 18 Feb 2024 10:35:30 +0000
Message-ID: <287706.c1951111435@nixpkgs.nixlore.dev>
In-Reply-To: <287706@nixpkgs.nixlore.dev>
References: <287706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287706#issuecomment-1951111435
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the feedback. Please check again. Now that this is part of the same expression, I think it would be nice to enable the tools output by default:
> 
>     * nfs-ganesha.out implies nfs-ganesha.tools
> 
>     * nfs-ganesha.tools doesn't imply nfs-ganesha.out
> 
> 
> Is this easily possible?

You could add the following:
```
meta.outputsToInstall = [ "out" "tools" ];
```

That should yield the desired result.
