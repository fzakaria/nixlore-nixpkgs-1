From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lightningcss:_1.27.0_=E2=86=92_1.28.0?=
Date: Mon, 04 Nov 2024 17:13:10 +0000
Message-ID: <353667.r2413645715@nixpkgs.nixlore.dev>
In-Reply-To: <353667@nixpkgs.nixlore.dev>
References: <353667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353667#pullrequestreview-2413645715
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Could you remove https://github.com/NixOS/nixpkgs/blob/f9c15bce32490d67e25aa14fb5a876c65b2f681d/pkgs/by-name/li/lightningcss/package.nix#L51

Building fine on `aarch64-linux` as far as I can see.

![image](https://github.com/user-attachments/assets/12884969-4557-4ca9-9363-64c3129e5a60)

EDIT:

```
❯  nom build .#lightningcss --system "aarch64-linux" --print-out-paths 
fetching git input 'git+file:///home/masum/Dev-Environment/nixpkgs'
warning: Git tree '/home/masum/Dev-Environment/nixpkgs' is dirty
Finished at 23:10:22 after 5s
/nix/store/16bijl2wygq5wph4i9y5l1m8f997c03h-lightningcss-1.28.0
```

Build succedded, before running nixpkgs-review, let me push a commit updating aarch64-linux builds.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
