From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 4.1.1 -> 4.2.0
Date: Thu, 21 Dec 2023 10:49:07 +0000
Message-ID: <275257.c1866042339@nixpkgs.nixlore.dev>
In-Reply-To: <275257@nixpkgs.nixlore.dev>
References: <275257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275257#issuecomment-1866042339
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We haven't had any further progress with using system libraries since 4.1.1 right? Otherwise, seems to run fine for me.

I had progress with some of the bundled libraries, and I suggested a PR upstream at:

https://github.com/musescore/MuseScore/pull/19795

However, upstream doesn't seem to care much about it... Do we want to pull my patch to our distribution? I'm not sure... I will note I tested my patch with the Nixpkgs build.

I'm still fighting in fixing the nixosTest... It's a matter of hitting the right keys inside the VM.
