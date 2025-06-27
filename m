From: "VincentSaelzler" <VincentSaelzler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama: AMD GPU Not Detected Until Manual Service Restart
Date: Fri, 27 Jun 2025 00:35:53 +0000
Message-ID: <419097.c3010883386@nixpkgs.nixlore.dev>
In-Reply-To: <419097@nixpkgs.nixlore.dev>
References: <419097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419097#issuecomment-3010883386
X-GitHub-Login: VincentSaelzler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the version of Ollama I am using. If there is a better or easier way to determine the version, please let me know!

```sh
readlink -f $(which ollama)
/nix/store/5bkfxib5w2vrzrwv48919m9vyyrrd9v5-ollama-0.7.0/bin/ollama
```

In the meantime, I will investigate whether the issue is related to another service dependency. The system is very nearly at all defaults, so I imagine this issue would affect other users who want to run Ollama as a service, not just me.
