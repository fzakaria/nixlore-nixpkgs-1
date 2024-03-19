From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Tue, 19 Mar 2024 15:24:04 +0000
Message-ID: <292494.c2007484219@nixpkgs.nixlore.dev>
In-Reply-To: <292494@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#issuecomment-2007484219
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> darwin build is broken

I am not an expert on Darwin, but a brief search shows it is only *partially* POSIX-compliant. Chawan claims to require a POSIX-compliant operating system, so Darwin may not be supported.
