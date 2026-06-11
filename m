From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Thu, 11 Jun 2026 17:05:45 +0000
Message-ID: <521762.r4478885684@nixpkgs.nixlore.dev>
In-Reply-To: <521762@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#pullrequestreview-4478885684
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260611170545.tX8Nac1Eth9PhHPohD7YVfoI7aYZ0ENhtrrWknG3pD0@z>

Changes requested.

Still the same error:
```
[ 97%] Linking CXX static library ../../bin/libgodot-cpp.linux.template_release.x86_64.a
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ar: invalid option -- 'e'
Usage: /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ar [emulation options] [-]{dmpqrstx}[abcDfilMNoOPsSTuvV] [--plugin <name>] [member-name] [count] archive-file file...
       /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ar -M [<mri-script]
```
Also, the commit message and PR title still contain the old version.

---

I didn't know that my GitHub profile looks scary and it wasn't my intention, I was going for minimalist :)
