From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 1.34.2 -> 1.37.0
Date: Sat, 28 Dec 2024 17:11:36 +0000
Message-ID: <364971.c2564382961@nixpkgs.nixlore.dev>
In-Reply-To: <364971@nixpkgs.nixlore.dev>
References: <364971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364971#issuecomment-2564382961
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I launch from the terminal that error appears in the terminal. I didn't test on my Nvidia rig yet tho, that rig has this GBM file.

Interesting, can you test it with other electron apps?
I just tried it on my AMD machine and the GUI opens and the app functions correctly, but on startup I have these errors repeated like 40 times: (also happens with other electron apps like element-desktop or discord)
```
[21976:1228/180704.866308:ERROR:gbm_wrapper.cc(79)] Failed to get fd for plane.: No such file or directory (2)                                                                                                    
[21976:1228/180704.866408:ERROR:gbm_wrapper.cc(262)] Failed to export buffer to dma_buf: No such file or directory (2)                                                                                            
```
It also happens with bruno on master, so it's unrelated to the update.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 364971`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bruno
- bruno-cli
