From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Tue, 05 Nov 2024 11:03:06 +0000
Message-ID: <353078.c2456873448@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2456873448
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot 2024-11-05 at 10 59 36](https://github.com/user-attachments/assets/6d87cbe1-e415-4588-8292-957369c94f71)

Took ages, but I'm happy to report that removing the `portaudio` override from `musescore`, and migrating `musescore` to the `apple-sdk` pattern, yields a usable build.

@doronbehar please have a look at my latest commit - the `portaudio` override is not needed anymore 

@emilazy @reckenrode thanks for input, really appreciate it
