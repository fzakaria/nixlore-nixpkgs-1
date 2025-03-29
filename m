From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gpsd (socket path)
Date: Sat, 29 Mar 2025 09:49:17 +0000
Message-ID: <393480.c2763260696@nixpkgs.nixlore.dev>
In-Reply-To: <393480@nixpkgs.nixlore.dev>
References: <393480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393480#issuecomment-2763260696
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also experimented the initial build command on my mac and I got the nondeterministic error, so you were right about my other machine (a remote linux instance) and hydra being similar. Thanks for helping me out with this. I'll create a pr soon

```sh
error: derivation '/nix/store/rq53a6s71ja71n495slbsbz8f7hnf7sw-gpsd-3.25.drv' may not be deterministic: output '/nix/store/g9rljgff9glb1h6k9q6g9y8jvkwqjvpg-gpsd-3.25' differs from '/nix/store/g9rljgff9glb1h6k9q6g9y8jvkwqjvpg-gpsd-3.25.check'
```
