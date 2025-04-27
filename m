From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sun, 27 Apr 2025 18:16:47 +0000
Message-ID: <383191.c2833578624@nixpkgs.nixlore.dev>
In-Reply-To: <383191@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#issuecomment-2833578624
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whisperx actually invokes ffmpeg with subprocess.run(), I don't think that LD_LIBRARY_PATH makeWrapper really does enough (or anything) to fix that. I think you just need to patch that, utilizing subtituteAll.
