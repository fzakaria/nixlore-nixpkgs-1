From: "DanTup" <DanTup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sat, 21 Oct 2023 17:29:55 +0000
Message-ID: <262188.c1773871172@nixpkgs.nixlore.dev>
In-Reply-To: <262188@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#issuecomment-1773871172
X-GitHub-Login: DanTup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hacker1024 I can't reply to the comment above, but re: this note about the Dart extension for VS Code:

> To my understanding, this is indeed an upstream bug. I don't think we should be fixing it here.

Can you elaborate on exactly why this is? I'm not familiar with NixOS so I don't understand the complexity of what's happening here but the Dart plugin looks for the snapshot to confirm that the path it found is actually a complete valid Dart SDK. I'm not sure why these files are missing from the SDK, so putting them back doesn't _feel_ like an upstream bug to me.

If someone is able to give a description of the complexities here (and the layout of the SDKs) that would really help me understand. I'm very much open to making changes to the VS Code extension to improve compatibility with more platforms, but I need to fully understand them and they need to make sense to me so that I can fully support them and ensure they continue to work in future.

Thanks!
