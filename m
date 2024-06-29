From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sat, 29 Jun 2024 22:19:49 +0000
Message-ID: <315409.c2198361007@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2198361007
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson one thing that comes to mind re. PW, is that ossia loads pipewire dynamically (through dlopen), would that influence anything with the way Nix works?
(note that it does the same for many other libraries, e.g. libasound, libjack, bluez etc)
