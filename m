From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.7.0 -> 0.9.0
Date: Sat, 24 May 2025 17:54:44 +0000
Message-ID: <402418.c2906952866@nixpkgs.nixlore.dev>
In-Reply-To: <402418@nixpkgs.nixlore.dev>
References: <402418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402418#issuecomment-2906952866
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested a couple of times, but the nixos test fails:
```
vm-test-run-shadps4-openorbis-example> !!! Test "running example works" failed with error: "action timed out after 900 tries with one-second pause in-between"
vm-test-run-shadps4-openorbis-example> !!! Traceback (most recent call last):
vm-test-run-shadps4-openorbis-example> !!!   File "<string>", line 60, in <module>
vm-test-run-shadps4-openorbis-example> !!!     retry(check_for_color(openorbisColor))
vm-test-run-shadps4-openorbis-example> !!!
vm-test-run-shadps4-openorbis-example> !!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
```
