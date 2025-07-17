From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript: minimize package-lock.json
Date: Thu, 17 Jul 2025 12:55:59 +0000
Message-ID: <414404.r3029423497@nixpkgs.nixlore.dev>
In-Reply-To: <414404@nixpkgs.nixlore.dev>
References: <414404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414404#pullrequestreview-3029423497
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry, I was busy with exams.

I hope in future release npmjs and github tarballs won't differ, for now I am fine with this.

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/414404/merge#typescript --print-out-paths --impure
/nix/store/8y2ckpw2l0arpw5hwkl5bc4mf4abgf12-typescript-5.8.3
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
