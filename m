From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 06 May 2025 15:22:22 +0000
Message-ID: <401807.c2855008004@nixpkgs.nixlore.dev>
In-Reply-To: <401807@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#issuecomment-2855008004
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocm build fails with

```
substituteStream() in derivation python3.12-torch-2.7.0: ERROR: pattern /opt/rocm doesn't match anything in file 'third_party/kineto/libkineto/CMakeLists.txt'
```
