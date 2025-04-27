From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sun, 27 Apr 2025 22:12:13 +0000
Message-ID: <383191.c2833663658@nixpkgs.nixlore.dev>
In-Reply-To: <383191@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#issuecomment-2833663658
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, it is working perfectly here now on ROCM on my 7900 XTX (I use a ctranslate2 fork in my local nixpkgs that works with amd gpus), cli and python repl/scripts. so if it works for you on mac gpu, for someone else with cuda and even with me with rocm/hip (that isn't even in nixpkgs master) I think this is good to go.

(actually, I have a tiny issue still with the alignment pass it optionally uses but that is unrelated to this PR, it is caused by aotriton usage in pytorch, since in nixpkgs-unstable aotriton is currently built for with -DAOTRITON_NOIMAGE_MODE=ON)
