From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter329: init at 3.29.2
Date: Wed, 26 Mar 2025 18:10:34 +0000
Message-ID: <384617.c2755361733@nixpkgs.nixlore.dev>
In-Reply-To: <384617@nixpkgs.nixlore.dev>
References: <384617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384617#issuecomment-2755361733
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## homer

```
ERR_PNPM_EAGAIN  EAGAIN: resource temporarily unavailable, copyfile '/build/tmp.tnjt6JgLvD/v3/files/dc/6b68d13b8cf959644b935f1192b02c71aa7a5cf653bd43b4480fa89eec8d4d3f16a2278ec8c3b40ab1fdb233b3173a78fd83590d6f739e0c9e8ff56c282557' -> '/build/source/node_modules/.pnpm/@eslint+config-array@0.19.0/node_modules/@eslint/config-array_tmp_67/LICENSE'
```

## rustdesk-flutter

```
error[E0583]: file not found for module `xt`
  --> /build/rustdesk-1.3.8-vendor/x11-2.19.0/src/lib.rs:38:1
   |
38 | pub mod xt;
   | ^^^^^^^^^^^
   |
   = help: to create the module `xt`, create file "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xt.rs" or "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xt/mod.rs"
   = note: if there is a `mod xt` elsewhere in the crate already, import it with `use crate::...` instead
```

## voicevox 

```
ERR_PNPM_EAGAIN  EAGAIN: resource temporarily unavailable, copyfile '/build/tmp.OMKHaItTIK/v3/files/72/d647f0cd86f236c41e40b8e23b81174011bee2729a7600be3554165b851df3ab829a76c64f5b47053897a1e7e99c152c689f4a3feda3648f33025a68ba3f06-exec' -> '/build/source/node_modules/.pnpm/mkdirp@0.5.6/node_modules/mkdirp_tmp_70/bin/cmd.js'
```
