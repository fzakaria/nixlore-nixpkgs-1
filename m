From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Fri, 06 Sep 2024 19:30:34 +0000
Message-ID: <339619.c2334689077@nixpkgs.nixlore.dev>
In-Reply-To: <339619@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#issuecomment-2334689077
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      To clarify, "this" above refers to patching out OpenCV's CMake requirement for CUDA version, correct

No, it refers to opencv enforcing that consumers use the same cuda version. It would've been ok of them to enforce that (we'd just compute a fixpoint) but they additionally enforce an upperbound on the cuda version which limits all downstream packages
