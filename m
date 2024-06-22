From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.7.0-unstable-2024-05-09 -> 1.9.2
Date: Sat, 22 Jun 2024 18:38:28 +0000
Message-ID: <321055.c2184150059@nixpkgs.nixlore.dev>
In-Reply-To: <321055@nixpkgs.nixlore.dev>
References: <321055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321055#issuecomment-2184150059
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Modeprobe`ing loads the kernel module, which I believe takes over mounting. I am not confident enough to merge this as it is, without comprehensive testing that this won't break like last time.

Ideally, issues like these should be fixed upstream, unless we are doing something very wrong with our testing suite.
