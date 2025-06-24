From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: pter
Date: Tue, 24 Jun 2025 12:41:29 +0000
Message-ID: <419502.c3000292357@nixpkgs.nixlore.dev>
In-Reply-To: <419502@nixpkgs.nixlore.dev>
References: <419502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419502#issuecomment-3000292357
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On this one tough the command `qpter` does not work, it returns `PyQt5 is not installed or could otherwise not be imported: No module named 'PyQt5'`. Mine is working

You can edit `withQt ? false` in my example to be `withQt ? true` instead.
