From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.40.1->0.41.1
Date: Thu, 03 Apr 2025 11:16:35 +0000
Message-ID: <394677.c2775423600@nixpkgs.nixlore.dev>
In-Reply-To: <394677@nixpkgs.nixlore.dev>
References: <394677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394677#issuecomment-2775423600
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/394677/merge#kitty" --print-out-paths --system "x86_64-darwin"
/nix/store/phzb8lrzvrkf00fm7hcarspwycgv4502-kitty-0.41.1
```
```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/394677/merge#kitty" --print-out-paths
/nix/store/cimc5vlfpj6knfffkh8b21kyvy0942pz-kitty-0.41.1
```

LGTM
