From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Tue, 08 Jul 2025 15:28:48 +0000
Message-ID: <390431.c3049408653@nixpkgs.nixlore.dev>
In-Reply-To: <390431@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#issuecomment-3049408653
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kernelwernel different error message but still fails to build for `x86_64-darwin`. As I suggested above, marking that platform as unsupported is always an option to get this package merged into nixpkgs. You could put up another PR to mark it supported again in the future.
