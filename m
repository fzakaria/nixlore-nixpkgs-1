From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.2.8
Date: Tue, 29 Apr 2025 07:49:31 +0000
Message-ID: <402539.c2837836046@nixpkgs.nixlore.dev>
In-Reply-To: <402539@nixpkgs.nixlore.dev>
References: <402539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402539#issuecomment-2837836046
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An approach is making the dep optional and configurable. 

I've taken this approach.
After discussions with upstream, the download of chromium and ffmpeg will have its own CLI command in a future release.
