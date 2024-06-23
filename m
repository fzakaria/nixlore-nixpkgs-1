From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: init at 1.0.0
Date: Sun, 23 Jun 2024 16:44:25 +0000
Message-ID: <321219.c2185148892@nixpkgs.nixlore.dev>
In-Reply-To: <321219@nixpkgs.nixlore.dev>
References: <321219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321219#issuecomment-2185148892
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh I think it's SIP flagging the app, as Nix sets all file dates to 1 second after Epoch. 

Happens to me with all pre-compiled apps, and the only way to fix it is to navigate to Settings -> Privacy and Security, scroll down the list, find the app rejection, and tap on "Open Anyway". You will get again a warning prompt, but this time you should have an option to actually open the app.

EDIT: This steps I do work on `aarch64-darwin`,  macOS Sonoma.
