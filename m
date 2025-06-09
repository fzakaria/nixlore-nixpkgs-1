From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.100 -> 1.11.102
Date: Mon, 09 Jun 2025 11:14:30 +0000
Message-ID: <410555.c2955486128@nixpkgs.nixlore.dev>
In-Reply-To: <410555@nixpkgs.nixlore.dev>
References: <410555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410555#issuecomment-2955486128
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/410555/merge#element-desktop" --print-out-paths --system "x86_64-darwin"
/nix/store/n9lr3fixflk52730rqaz6d8mmnqdbgpr-element-desktop-1.11.102
nix build "github:nixos/nixpkgs/refs/pull/410555/merge#element-desktop"     2.99s user 8.35s system 5% cpu 3:26.35 total
```

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/410555/merge#element-desktop" --print-out-paths                         
/nix/store/8dxpqfwavr1f96wsirkgrq3dxqzsh0ps-element-desktop-1.11.102
```
