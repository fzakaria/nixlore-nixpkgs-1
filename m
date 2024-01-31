From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_squeak_5.3-19459_=E2=86=92_6.0-22148?=
Date: Wed, 31 Jan 2024 12:27:42 +0000
Message-ID: <282414.c1919010635@nixpkgs.nixlore.dev>
In-Reply-To: <282414@nixpkgs.nixlore.dev>
References: <282414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282414#issuecomment-1919010635
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you disable this patch, and fix other problems, you get the following error:

```
clean? checking for gcc... gcc
checking whether the C compiler works... no
configure: error: in '/build/source/building/linux64x64/squeak.cog.spur/build':
configure: error: C compiler cannot create executables
See 'config.log' for more details
```
