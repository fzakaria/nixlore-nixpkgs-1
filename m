From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Tue, 15 Oct 2024 19:26:40 +0000
Message-ID: <328247.c2414836271@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2414836271
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage this must be something on master, maybe after the staging merge?

```
❯ nom build .#python3Packages.torch --print-out-paths
Finished at 19:25:54 after 0s
/nix/store/il8f68xzsa9xxy5lbvg9dp9bj8rhs291-python3.12-torch-2.4.1
```
