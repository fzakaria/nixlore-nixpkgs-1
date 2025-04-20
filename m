From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: apple-sdk_14 -> apple-sdk_15 starting with version 138
Date: Sun, 20 Apr 2025 20:34:56 +0000
Message-ID: <400163.c2817329855@nixpkgs.nixlore.dev>
In-Reply-To: <400163@nixpkgs.nixlore.dev>
References: <400163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400163#issuecomment-2817329855
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assuming we test thunderbird builds.

Meh...
```bash
 > error[E0599]: no method named `setAlignment_` found for struct `objc::StrongRef<NSMutableParagraphStyle>` in the current scope
       >     --> toolkit/crashreporter/client/app/src/ui/macos/mod.rs:1064:24
       >      |
       > 1064 |                     ps.setAlignment_(cocoa::NSTextAlignmentRight);
       >      |                        ^^^^^^^^^^^^^
       >      |
       >     ::: toolkit/crashreporter/client/app/src/ui/macos/objc.rs:68:1
```
