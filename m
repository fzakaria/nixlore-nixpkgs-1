From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: can't persistently store runner files
Date: Fri, 29 Dec 2023 01:27:17 +0000
Message-ID: <277188.c1871661909@nixpkgs.nixlore.dev>
In-Reply-To: <277188@nixpkgs.nixlore.dev>
References: <277188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277188#issuecomment-1871661909
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the current message says "Modify the systemd service. Can be used to, e.g., adjust the sandboxing options." To me that's enough to start googling systemd options.

I'm not super against it though. (Isn't `man systemd.exec` sufficient?)
