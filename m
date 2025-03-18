From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] freeimage: unstable-2021-11-01 -> 3.18.0-unstable-2024-04-18
Date: Tue, 18 Mar 2025 18:03:50 +0000
Message-ID: <369766.c2734266157@nixpkgs.nixlore.dev>
In-Reply-To: <369766@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766#issuecomment-2734266157
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They used to before by looking at hydra, but builds stopped since `freeimage` is marked insecure. Most of them are rather under-maintained, and also when their dependancies get updated `nixpkgs-review` will not build and take anything related to `freeimage` under consideration because it's marked as insecure.

And also `deepin.deepin-camera` is now removed:
```
error: 'deepin.deepin-camera' has been removed as it was unmaintained in nixpkgs, Please use 'snapshot' instead
```

EDIT: `arrayfire` is marked broken here: https://github.com/NixOS/nixpkgs/pull/383432
