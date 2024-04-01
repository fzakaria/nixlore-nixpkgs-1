From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.5.1 -> 0.5.3, build from source
Date: Mon, 01 Apr 2024 18:42:22 +0000
Message-ID: <288210.c2030337581@nixpkgs.nixlore.dev>
In-Reply-To: <288210@nixpkgs.nixlore.dev>
References: <288210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288210#issuecomment-2030337581
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @dotlambda, thanks for this PR!

Just to keep it up-to-date, **[jeffvli/feishin v0.6.1](https://github.com/jeffvli/feishin/releases/tag/v0.6.1)** has been released.

Notice the release notes mention having downgraded from Electron v27 to **v26** to restore compatibility with macOS 10.13 and 10.14 (https://github.com/jeffvli/feishin/issues/534), but that issue was later re-opened as [that didn't fix it](https://github.com/jeffvli/feishin/issues/534#issuecomment-1999313717):
> I know for sure that Electron v25 works, but we need to find out which version if any v26 will work.
