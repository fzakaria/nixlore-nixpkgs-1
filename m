From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Unity Hub] Unity 6 process failing to start.
Date: Thu, 03 Oct 2024 00:52:22 +0000
Message-ID: <346038.c2390291301@nixpkgs.nixlore.dev>
In-Reply-To: <346038@nixpkgs.nixlore.dev>
References: <346038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346038#issuecomment-2390291301
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try running the unity editor itself from the command line as described in the error log? You'll want to run it with the FHS env that unityhub uses, you can find it with `cat $(which unityhub)`, it's the file in quotes that ends in `unityhub-fhs-env`. Just prefix your launch command with it.

I can install unity 6 and test it myself later, that is, if unity decides to work
