From: "tajo48" <tajo48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Tracy_0.11.1_=E2=86=92_0.12.1?=
Date: Wed, 04 Feb 2026 00:39:08 +0000
Message-ID: <417177.c3844587451@nixpkgs.nixlore.dev>
In-Reply-To: <417177@nixpkgs.nixlore.dev>
References: <417177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417177#issuecomment-3844587451
X-GitHub-Login: tajo48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@griffi-gh yup that would be epic I'm also here bc of the bevy btw
however the bevy 0.18 uses client that is compatible with tracy 0.13.1

[amnesia@nixos:~/Rust/AI/ppo-vr]$ cargo tree --features bevy/trace_tracy | grep tracy
│   │   │   │   │   │   │   └── tracing-tracy v0.11.4
│   │   │   │   │   │   │       └── tracy-client v0.18.4
│   │   │   │   │   │   │           └── tracy-client-sys v0.28.0
│   │   │   │   │   │   ├── tracy-client v0.18.4 (*)
