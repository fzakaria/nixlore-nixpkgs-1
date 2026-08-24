From: "nikolaiser" <nikolaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Mon, 24 Aug 2026 07:10:48 +0000
Message-ID: <345652.c5391877641@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-5391877641
X-GitHub-Login: nikolaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pathob Thanks a lot for the update! I tried upgrading to the new version of the PR and got this error on the service startup
```
 /nix/store/2yyjbizwnzhlpaax4iwb41l7am3397a2-omada-software-controller-6.2.14.11/bin/omada: /nix/store/2yyjbizwnzhlpaax4iwb41l7am3397a2-omada-software-controller-6.2.14.11/bin/control.sh: /bin/bash: bad interpreter: No such file or director
```

It's not the MongoDB-related error that you mentioned, right?
