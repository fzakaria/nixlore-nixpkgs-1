From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Wed, 27 Mar 2024 23:50:18 +0000
Message-ID: <299606.c2024165957@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2024165957
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@workingjubilee That's totally fair, though your argument sounds a lot like "users ignorant enough to poorly name a personal script *should know better*." Also, the inscrutable failure modes (just a `(signal: 9, SIGKILL: kill)`) make it pretty tough for a lowly hobbyist like myself to figure out what's going on or what to do about it. It seems that there are a few ways that rust could make this much easier -- shelling out to an external binary without any knobs to turn makes it tough for me to decide how I should work around this issue.

@reckenrode does this answer your question?

```
$ readlink -f $(type -p strip)
/nix/store/j0w1bxkg0lyw39dwsh3zpqzac2l05dkp-binutils-wrapper-2.40/bin/strip
```
