From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 18:08:34 +0000
Message-ID: <403091.c2849344575@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849344575
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
out_path=$(nix-build -A pocl)
echo "$out_path"
nix hash path "$out_path"
```
On all 3 of my machines the output is:
```
/nix/store/0ica7dqkvx9p8l7zxxw32931qfy48jbl-pocl-6.0-unstable-2025-01-02
sha256-5kzpZL6IZXoOYrUvbPJlYVK7tE2yKXKDwxmtiioS+CA=
```

`Intel(R) Core(TM) i7-6700K CPU @ 4.00GHz`:
`avx avx2 ht lm nx pae sse sse2 sse3 sse4_1 sse4_2 ssse3 vmx`

`Intel(R) Core(TM) i7-7500U CPU @ 2.70GHz`:
`avx avx2 ht lm nx pae sse sse2 sse3 sse4_1 sse4_2 ssse3 vmx`

`AMD Embedded G-Series GX-420GI Radeon R7E`:       
`avx avx2 ht lm nx pae sse sse2 sse3 sse4_1 sse4_2 sse4a ssse3 svm`
