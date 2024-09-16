From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: configure it via module system
Date: Mon, 16 Sep 2024 12:41:58 +0000
Message-ID: <342188.c2352811042@nixpkgs.nixlore.dev>
In-Reply-To: <342188@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188#issuecomment-2352811042
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you have individual options, you could also experiment with having the buildInputs deps declared with each option like I did with ffmpeg.
